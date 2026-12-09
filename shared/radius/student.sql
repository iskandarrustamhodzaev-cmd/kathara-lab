USE radius;
INSERT INTO radcheck (username, attribute, op, value)
SELECT 'tlsstudent', 'Cleartext-Password', ':=', 'Student123'
WHERE NOT EXISTS (SELECT 1 FROM radcheck WHERE username='tlsstudent' AND attribute='Cleartext-Password');

INSERT INTO radcheck (username, attribute, op, value)
SELECT 'teststudent2', 'Cleartext-Password', ':=', 't42tergea35y#'
WHERE NOT EXISTS (SELECT 1 FROM radcheck WHERE username='teststudent2' AND attribute='Cleartext-Password');
