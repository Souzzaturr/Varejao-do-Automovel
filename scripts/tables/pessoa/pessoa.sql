-- ============================================================
--              Pessoas Cadastradas no Sistema
-- ============================================================

CREATE TABLE pessoa (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(80),
	email VARCHAR(40),
	descricao TEXT,
	tipo_habilitacao VARCHAR(1),
	telefone VARCHAR(11),
	--- Constraints ---
	CONSTRAINT tipo_habilitacao_valido CHECK (tipo_habilitacao IN ('A', 'B', 'C', 'D', 'E'))
);

CREATE INDEX IF NOT EXISTS idx_pessoa_nome ON pessoa(nome);