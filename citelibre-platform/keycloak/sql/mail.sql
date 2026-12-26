-- Mail server of Keycloak (address check, lost password): Mailpit. Imported after init.sql (alphabetical order)
INSERT INTO `REALM_SMTP_CONFIG` (`REALM_ID`, `NAME`, `VALUE`)
SELECT r.`ID`, c.`NAME`, c.`VALUE` FROM `REALM` r JOIN (
  SELECT 'host' AS `NAME`, 'mailpit' AS `VALUE`
  UNION SELECT 'port', '1025'
  UNION SELECT 'from', 'no-reply@citelibre.org'
  UNION SELECT 'fromDisplayName', 'CiteLibre'
  UNION SELECT 'starttls', 'false'
  UNION SELECT 'ssl', 'false'
  UNION SELECT 'auth', 'false'
) c WHERE r.`NAME` IN ('citelibre_frontoffice', 'citelibre_backoffice');
