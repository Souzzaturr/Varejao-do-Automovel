-- ============================================================
--                Especificação: Pessoa Física
-- ============================================================

CREATE TABLE fisica (
	cpf VARCHAR(11) PRIMARY KEY,
	idade INTEGER,
	sexo VARCHAR(1),
	pessoa INTEGER,
	--- Constraints ---
	CONSTRAINT pessoa_idade_valida CHECK (idade >= 18),
	CONSTRAINT fk_fisica_pessoa FOREIGN KEY(pessoa) REFERENCES pessoa(id)
);