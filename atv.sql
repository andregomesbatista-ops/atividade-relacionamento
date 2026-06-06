-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

CREATE TABLE public.usuario (
  id integer NOT NULL,
  nome character varying,
  CONSTRAINT usuario_pkey PRIMARY KEY (id)
);
CREATE TABLE public.perfil (
  id_perfil integer NOT NULL,
  bio text,
  usuario_id integer UNIQUE,
  CONSTRAINT fk_perfil_usuario FOREIGN KEY (usuario_id) REFERENCES public.usuario(id)
);
CREATE TABLE public.pedido (
  id_ped integer NOT NULL,
  usuario_id integer NOT NULL,
  CONSTRAINT pedido_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuario(id)
);
CREATE TABLE public.curso (
  id_curso integer NOT NULL,
  nome character varying,
  CONSTRAINT curso_pkey PRIMARY KEY (id_curso)
);
CREATE TABLE public.usuario_curso (
  usuario_id integer NOT NULL,
  curso_id integer NOT NULL,
  CONSTRAINT usuario_curso_pkey PRIMARY KEY (usuario_id, curso_id),
  CONSTRAINT usuario_curso_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuario(id),
  CONSTRAINT usuario_curso_curso_id_fkey FOREIGN KEY (curso_id) REFERENCES public.curso(id_curso)
);
