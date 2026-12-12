-- ============================================================
--        Prestações de Serviço Feitas por Pessoas
-- ============================================================

CREATE TABLE prestacao_servico (
	pessoa INTEGER,
	servico INTEGER,
	--- Constraints ---
	CONSTRAINT pk_prestacao_servico PRIMARY KEY(pessoa, servico),
	CONSTRAINT fk_prestacao_servico_pessoa FOREIGN KEY(pessoa) REFERENCES pessoa(id),
	CONSTRAINT fk_prestacao_servico_servico FOREIGN KEY(servico) REFERENCES servico(id)
);
