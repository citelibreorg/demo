-- The dashboard installed in Kibana by citelibre-platform/kibana/init.sh, already imported in the
-- application: otherwise an agent has to import it (Tableaux de bord Kibana > Importer).
INSERT IGNORE INTO kibana_dashboard (idkibanadashboard, title) VALUES ('e8a3986c-1690-47c8-b886-0d38bcb3afe2', 'Rendez-vous');
