export const SUPABASE_TABLES = {
  directRequests:
    import.meta.env.VITE_SUPABASE_DIRECT_REQUESTS_TABLE ||
    "fonapa_direct_collaboration_requests",
  prioritySelections:
    import.meta.env.VITE_SUPABASE_PRIORITY_SELECTIONS_TABLE ||
    "fonapa_priority_selections",
};
