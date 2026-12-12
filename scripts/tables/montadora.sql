-- ============================================================
--                  Montadoras de Veículo
-- ============================================================

CREATE TABLE montadora (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(80),
	--- Constraints ---
	CONSTRAINT nome_unico UNIQUE (nome)
);
