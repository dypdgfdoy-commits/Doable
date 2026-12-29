-- Enable the Next.js (App Router) framework by default, alongside vite-react.
--
-- 091_disable_nextjs_default downgraded installs whose `enabled_frameworks`
-- was exactly ["vite-react","nextjs-app"] to ["vite-react"]. The adapter,
-- templates (nextjs-blank / nextjs-todo-app) and AI prompt file are all
-- shipped again, and the code default (`DEFAULT_ENABLED` in
-- frameworks/init.ts) now includes nextjs-app.
--
-- This migration restores nextjs-app ONLY for rows that still hold the
-- vite-only default written by 091 — operators who explicitly narrowed the
-- set to something else (or enabled more frameworks) are left untouched.
--
-- Idempotent: re-running is a no-op once the value already lists nextjs-app.

UPDATE platform_config
SET    value      = '["vite-react", "nextjs-app"]'::jsonb,
       updated_at = now()
WHERE  key = 'enabled_frameworks'
  AND  value = '["vite-react"]'::jsonb;
