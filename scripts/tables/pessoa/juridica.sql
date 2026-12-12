-- ============================================================
--              Especificação: Pessoa Jurídica
-- ============================================================

CREATE TABLE juridica (
	cnpj VARCHAR(14) PRIMARY KEY,
	setor VARCHAR(80),
	pessoa INTEGER,
	--- Constraints ---
	CONSTRAINT fk_juridica_pessoa FOREIGN KEY(pessoa) REFERENCES pessoa(id)
);
