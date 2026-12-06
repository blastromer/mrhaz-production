import fs from "fs";
import { createClient } from "@supabase/supabase-js";

const env = Object.fromEntries(
  fs
    .readFileSync(".env.local", "utf8")
    .split(/\r?\n/)
    .filter((line) => line && !line.startsWith("#") && line.includes("="))
    .map((line) => {
      const i = line.indexOf("=");
      return [
        line.slice(0, i).trim(),
        line
          .slice(i + 1)
          .trim()
          .replace(/^["']|["']$/g, ""),
      ];
    }),
);

const passwordKeys = [
  "SUPABASE_DB_PASSWORD",
  "POSTGRES_PASSWORD",
  "DB_PASSWORD",
  "DATABASE_PASSWORD",
];
const passwordKey = passwordKeys.find((key) => Boolean(env[key]));
const password = passwordKey ? env[passwordKey] : null;
const poolerHost = "aws-0-ap-southeast-2.pooler.supabase.com";
const projectRef = "ycswinnariieozynyxww";

if (!password) {
  console.log(
    JSON.stringify({
      ok: false,
      reason: "missing_db_password",
      hint: "Add SUPABASE_DB_PASSWORD to .env.local, or run the SQL in Supabase SQL Editor.",
    }),
  );
  process.exit(4);
}

let pg;
try {
  pg = await import("pg");
} catch {
  const { execSync } = await import("child_process");
  execSync("npm install pg --no-save", { stdio: "inherit" });
  pg = await import("pg");
}

const sql = fs.readFileSync(
  "supabase/migrations/202603280010_finance_expenses.sql",
  "utf8",
);

const connectionString = `postgresql://postgres.${projectRef}:${encodeURIComponent(password)}@${poolerHost}:5432/postgres`;
const client = new pg.default.Client({
  connectionString,
  ssl: { rejectUnauthorized: false },
});

try {
  await client.connect();
  await client.query(sql);
  console.log(JSON.stringify({ ok: true, applied: true }));
} finally {
  await client.end().catch(() => {});
}

const admin = createClient(env.NEXT_PUBLIC_SUPABASE_URL, env.SUPABASE_SERVICE_ROLE_KEY, {
  auth: { autoRefreshToken: false, persistSession: false },
});
const { error } = await admin.from("finance_expenses").select("id").limit(1);
console.log(
  JSON.stringify({
    verified: !error,
    error: error?.message ?? null,
  }),
);
