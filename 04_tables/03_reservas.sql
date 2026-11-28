-- drop table `beach_group`.`reservas`;

create table `beach_group`.`reservas` (
	`oid_reserva` BIGINT not null AUTO_INCREMENT,

	`oid_usuario` BIGINT not null,
	`oid_quadra` BIGINT not null,

	`dat_reserva` DATE not null,
	`hor_inicio` INT not null,

	`vlr_reserva` DECIMAL(10, 2) not null,

	`ind_confirmada` BOOLEAN not null DEFAULT FALSE,
	`ind_pago` BOOLEAN not null DEFAULT FALSE,

	`vlr_multa_cancelamento` DECIMAL(10, 2) DEFAULT 0,

	`dat_criacao` DATETIME not null,
	`dat_alteracao` DATETIME not null,

	primary key (`oid_reserva`),

	constraint `fk_reserva_usuario`
		foreign key (`oid_usuario`)
		references `beach_group`.`usuarios` (`oid_usuario`),

	constraint `fk_reserva_quadra`
		foreign key (`oid_quadra`)
		references `beach_group`.`quadras` (`oid_quadra`),

	constraint `uk_reserva_horario`
		unique (`oid_quadra`, `dat_reserva`, `hor_inicio`)
)
-- engine = InnoDB
;
