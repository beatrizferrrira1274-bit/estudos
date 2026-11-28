// Mesmo projeto Supabase do app de finanças da Beatriz (o login é o mesmo; os dados ficam na tabela "estudos").
// A "anon public key" pode ficar pública: quem protege os dados é o login + as regras do banco (supabase.sql).
// Se apagar os dois valores, o app funciona sem login e guarda os dados só no navegador.
window.EST_CONFIG = {
  supabaseUrl: 'https://syzfthhygvtfhvwjxmth.supabase.co',
  supabaseKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InN5emZ0aGh5Z3Z0Zmh2d2p4bXRoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTU4MTg0NjksImV4cCI6MjExMTM5NDQ2OX0.PaduAax-bJPQCdARVxQ2J4GITh_wlIadAse7WQh3RAY'
};
