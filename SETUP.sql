-- ─────────────────────────────────────────────────
--  YT TRACKER — Run this ONCE in Supabase SQL Editor
-- ─────────────────────────────────────────────────

DROP TABLE IF EXISTS videos;

CREATE TABLE videos (
  id                  TEXT PRIMARY KEY,
  title               TEXT DEFAULT '',
  stage               TEXT DEFAULT 'Research',
  created_at          TIMESTAMPTZ DEFAULT NOW(),
  updated_at          TIMESTAMPTZ DEFAULT NOW(),
  r_comp_title        TEXT DEFAULT '',
  r_comp_transcript   TEXT DEFAULT '',
  r_director_prompts  TEXT DEFAULT '',
  r_thumb_img         TEXT DEFAULT '',
  r_scholar_pdf       TEXT DEFAULT '',
  w_script            TEXT DEFAULT '',
  w_pack_title        TEXT DEFAULT '',
  w_thumb_prompt      TEXT DEFAULT '',
  w_thumb             TEXT DEFAULT '',
  w_img_prompts       TEXT DEFAULT '',
  w_vid_prompts       TEXT DEFAULT '',
  w_timeline          TEXT DEFAULT '',
  p_description       TEXT DEFAULT '',
  p_tags              TEXT DEFAULT '',
  p_status            TEXT DEFAULT '',
  p_avatar_img        TEXT DEFAULT '',
  approvals           JSONB DEFAULT '{"heygen":false,"youtube":false}',
  files_meta          JSONB DEFAULT '{}'
);

ALTER TABLE videos ENABLE ROW LEVEL SECURITY;

CREATE POLICY "team_access" ON videos
  FOR ALL TO authenticated
  USING (true) WITH CHECK (true);

ALTER PUBLICATION supabase_realtime ADD TABLE videos;

-- Storage policies for yt-files bucket
CREATE POLICY "team_upload"   ON storage.objects FOR INSERT TO authenticated WITH CHECK (bucket_id = 'yt-files');
CREATE POLICY "team_read"     ON storage.objects FOR SELECT TO authenticated USING (bucket_id = 'yt-files');
CREATE POLICY "team_update"   ON storage.objects FOR UPDATE TO authenticated USING (bucket_id = 'yt-files');
CREATE POLICY "public_read"   ON storage.objects FOR SELECT TO public        USING (bucket_id = 'yt-files');

SELECT 'Done! ' || count(*) || ' videos.' FROM videos;
