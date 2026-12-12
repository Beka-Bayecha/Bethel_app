const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

function jsonResponse(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

Deno.serve(async (request: Request) => {
  if (request.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (request.method !== "POST") {
    return jsonResponse({ error: "Method not allowed." }, 405);
  }

  const apiKey = Deno.env.get("BETHEL_AI_API_KEY");
  const baseUrl = Deno.env.get("BETHEL_AI_BASE_URL")?.replace(/\/+$/, "");
  const model = Deno.env.get("BETHEL_AI_MODEL");
  const supabaseUrl = Deno.env.get("SUPABASE_URL");
  const supabasePublicKey =
    Deno.env.get("SUPABASE_PUBLISHABLE_KEY") ??
    Deno.env.get("SUPABASE_ANON_KEY");
  const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (
    !apiKey ||
    !baseUrl ||
    !model ||
    !supabaseUrl ||
    !supabasePublicKey ||
    !serviceRoleKey
  ) {
    return jsonResponse({ error: "AI service is not configured." }, 503);
  }

  let payload: unknown;
  try {
    payload = await request.json();
  } catch {
    return jsonResponse({ error: "Request body must be valid JSON." }, 400);
  }

  if (
    typeof payload !== "object" ||
    payload === null ||
    !("messages" in payload) ||
    !Array.isArray(payload.messages) ||
    payload.messages.length === 0 ||
    payload.messages.length > 20
  ) {
    return jsonResponse({ error: "Invalid chat history." }, 400);
  }

  const messages: { role: "user" | "assistant"; content: string }[] = [];
  let totalCharacters = 0;
  for (const message of payload.messages) {
    if (
      typeof message !== "object" ||
      message === null ||
      !("role" in message) ||
      !("content" in message) ||
      (message.role !== "user" && message.role !== "assistant") ||
      typeof message.content !== "string"
    ) {
      return jsonResponse({ error: "Invalid chat message." }, 400);
    }

    const content = message.content.trim();
    if (!content || content.length > 4000) {
      return jsonResponse({ error: "Chat message length is invalid." }, 400);
    }
    totalCharacters += content.length;
    messages.push({ role: message.role, content });
  }

  if (
    totalCharacters > 16000 ||
    messages[messages.length - 1].role !== "user"
  ) {
    return jsonResponse({ error: "Chat history exceeds allowed limits." }, 400);
  }

  const authorization = request.headers.get("Authorization");
  if (!authorization) {
    return jsonResponse({ error: "Authentication is required." }, 401);
  }

  try {
    const userResponse = await fetch(`${supabaseUrl}/auth/v1/user`, {
      headers: {
        apikey: supabasePublicKey,
        Authorization: authorization,
      },
    });
    if (!userResponse.ok) {
      return jsonResponse({ error: "Authentication is required." }, 401);
    }

    const user = await userResponse.json();
    if (typeof user.id !== "string") {
      return jsonResponse({ error: "Authentication is required." }, 401);
    }

    const quotaResponse = await fetch(
      `${supabaseUrl}/rest/v1/rpc/consume_bethel_ai_request`,
      {
        method: "POST",
        headers: {
          apikey: serviceRoleKey,
          Authorization: `Bearer ${serviceRoleKey}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          p_user_id: user.id,
          p_usage_date: new Date().toISOString().slice(0, 10),
          p_daily_limit: 30,
        }),
      },
    );
    if (!quotaResponse.ok) {
      return jsonResponse({ error: "AI usage limit could not be checked." }, 503);
    }
    if (await quotaResponse.json() !== true) {
      return jsonResponse({ error: "Daily AI request limit reached." }, 429);
    }
  } catch {
    return jsonResponse({ error: "AI usage limit could not be checked." }, 503);
  }

  try {
    const response = await fetch(`${baseUrl}/chat/completions`, {
      method: "POST",
      headers: {
        Authorization: `Bearer ${apiKey}`,
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        model,
        messages: [
          {
            role: "system",
            content:
              "You are BETHEL, a respectful Christian learning companion. " +
              "Help users explore Scripture and Christian living without " +
              "claiming certainty where interpretations differ. Never invent " +
              "Bible quotations or references; distinguish paraphrase from " +
              "quotation. Encourage users to consult their Bible and trusted " +
              "pastoral support for personal or urgent matters. Do not present " +
              "yourself as a pastor, therapist, or emergency service.",
          },
          ...messages,
        ],
        temperature: 0.4,
        max_tokens: 700,
      }),
    });

    if (!response.ok) {
      return jsonResponse(
        { error: "AI provider request failed.", status: response.status },
        502,
      );
    }

    const result = await response.json();
    const reply = result?.choices?.[0]?.message?.content;
    if (typeof reply !== "string" || !reply.trim()) {
      return jsonResponse({ error: "AI provider returned no response." }, 502);
    }

    return jsonResponse({ reply: reply.trim() });
  } catch {
    return jsonResponse({ error: "AI provider could not be reached." }, 502);
  }
});
