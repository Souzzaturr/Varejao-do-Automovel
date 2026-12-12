-- ============================================================
--                  Unidades de venda
-- ============================================================

CREATE TABLE unidade (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(80),
	cep VARCHAR(8)
);