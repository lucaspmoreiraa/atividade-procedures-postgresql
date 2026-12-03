CALL cadastrar_sessao(
    4,
    2,
    1,
    '2027-01-15 14:00:00',
    150.00
);

SELECT * FROM sessoes;


SELECT id, valor, status
FROM sessoes
ORDER BY id DESC;

CALL aplicar_desconto_sessao(2, 20);

SELECT id, valor, status
FROM sessoes
WHERE id = 2;


CALL trocar_convenio(4, 2);

SELECT
    p.id,
    p.nome,
    c.nome AS convenio,
    c.percentual_cobertura
FROM pacientes p
INNER JOIN convenios c
    ON p.convenio_id = c.id
WHERE p.id = 4;
