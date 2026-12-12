-- ============================================================
--           Tipos de Serviço Ofertados por Unidades
-- ============================================================

CREATE TABLE tipo_servico_ofertado_unidade (
	id SERIAL PRIMARY KEY,
	unidade INTEGER,
	tipo_servico INTEGER,
	--- Constraints ---
	CONSTRAINT fk_tipo_servico_ofertado_unidade_unidade FOREIGN KEY(unidade) REFERENCES unidade(id),
	CONSTRAINT fk_tipo_servico_ofertado_unidade_tipo_servico FOREIGN KEY(tipo_servico) REFERENCES tipo_servico(id)
);
