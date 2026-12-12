-- ============================================================
--              Serviços Realizados em Veículos
-- ============================================================

CREATE TABLE servico (
	id SERIAL PRIMARY KEY,
	descricao TEXT,
	data_hora TIMESTAMPTZ,
	veiculo INTEGER,
	tipo_servico_ofertado_unidade INTEGER,
	--- Constraints ---
	CONSTRAINT fk_servico_veiculo FOREIGN KEY(veiculo) REFERENCES veiculo(id),
	CONSTRAINT fk_servico_tipo_servico_ofertado_unidade FOREIGN KEY(tipo_servico_ofertado_unidade) REFERENCES tipo_servico_ofertado_unidade(id)
);
