-- ============================================================
-- 						Veículos
-- ============================================================

CREATE TABLE veiculo (
	id SERIAL PRIMARY KEY,
	valor INTEGER,
	tipo_habilitacao VARCHAR(1),
	placa VARCHAR(8),
	chassi VARCHAR(17),
	ano VARCHAR(4),
	modelo VARCHAR(50),
	cor VARCHAR(80),
	km INTEGER,
	data_hora_compra TIMESTAMPTZ,
	montadora INTEGER,
	unidade INTEGER,
	fornecedor INTEGER,
	comprador INTEGER,
	--- Constraints ---
	CONSTRAINT placa_valida CHECK (placa ~ '^[A-Za-z]{3}-[0-9]{4}$' OR placa ~ '^[A-Za-z]{3}[0-9]{1}[A-Za-z]{1}[0-9]{2}$'),
	CONSTRAINT placa_unica UNIQUE (placa),
	CONSTRAINT fk_veiculo_montadora FOREIGN KEY(montadora) REFERENCES montadora(id),
	CONSTRAINT fk_veiculo_unidade FOREIGN KEY(unidade) REFERENCES unidade(id),
	CONSTRAINT fk_veiculo_fornecedor FOREIGN KEY(fornecedor) REFERENCES pessoa(id),
	CONSTRAINT fk_veiculo_comprador FOREIGN KEY(comprador) REFERENCES pessoa(id),
	CONSTRAINT comprador_diferente_fornecedor CHECK (
		fornecedor IS NOT NULL
        AND comprador IS NOT NULL
		AND fornecedor != comprador
    )
);

CREATE INDEX IF NOT EXISTS idx_veiculo_modelo ON veiculo (modelo);
