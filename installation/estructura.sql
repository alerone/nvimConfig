--
-- PostgreSQL database dump
--

\restrict bdNtcHbaSVLyQMHA4teWzphtcaPZ3cm66kByttEyL7s37hOIPcmwXNz01bqELrA

-- Dumped from database version 13.22 (Debian 13.22-1.pgdg13+1)
-- Dumped by pg_dump version 18.1 bnna.net+pgvector +icu,llvm-19,lz4,openssl-3,readline,zlib,zstd -tzdata

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: gov_schema; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA gov_schema;


ALTER SCHEMA gov_schema OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: acceptance_criteria; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.acceptance_criteria (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    available_parameters json NOT NULL
);


ALTER TABLE gov_schema.acceptance_criteria OWNER TO postgres;

--
-- Name: access_rights; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.access_rights (
    id integer NOT NULL,
    label character varying,
    description character varying,
    resource character varying,
    origin character varying(20) DEFAULT 'LOCAL'::character varying NOT NULL,
    external_system_id uuid,
    publishable_to_federation boolean DEFAULT false NOT NULL
);


ALTER TABLE gov_schema.access_rights OWNER TO postgres;

--
-- Name: access_rights_seq; Type: SEQUENCE; Schema: gov_schema; Owner: postgres
--

CREATE SEQUENCE gov_schema.access_rights_seq
    START WITH 4
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gov_schema.access_rights_seq OWNER TO postgres;

--
-- Name: agent_group_members; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.agent_group_members (
    "group" uuid NOT NULL,
    agent uuid NOT NULL
);


ALTER TABLE gov_schema.agent_group_members OWNER TO postgres;

--
-- Name: agents; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.agents (
    id uuid NOT NULL,
    type character varying,
    name character varying,
    homepage character varying,
    email character varying
);


ALTER TABLE gov_schema.agents OWNER TO postgres;

--
-- Name: catalogs; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.catalogs (
    id uuid NOT NULL,
    homepage character varying,
    "default" boolean
);


ALTER TABLE gov_schema.catalogs OWNER TO postgres;

--
-- Name: categories; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.categories (
    title character varying NOT NULL,
    description character varying,
    parent character varying,
    origin character varying(20) DEFAULT 'LOCAL'::character varying NOT NULL,
    external_system_id uuid
);


ALTER TABLE gov_schema.categories OWNER TO postgres;

--
-- Name: categories_glossaries; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.categories_glossaries (
    category character varying NOT NULL,
    glossary_id uuid NOT NULL
);


ALTER TABLE gov_schema.categories_glossaries OWNER TO postgres;

--
-- Name: categories_resources; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.categories_resources (
    category character varying NOT NULL,
    resource_id uuid NOT NULL
);


ALTER TABLE gov_schema.categories_resources OWNER TO postgres;

--
-- Name: columns; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.columns (
    id uuid NOT NULL,
    data_type character varying,
    "position" integer,
    num_records integer,
    is_private boolean,
    structured_distribution uuid
);


ALTER TABLE gov_schema.columns OWNER TO postgres;

--
-- Name: conditions; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.conditions (
    id uuid NOT NULL,
    rule_id uuid NOT NULL,
    validation_kind_id integer NOT NULL,
    validation_params json NOT NULL,
    acceptance_criteria_id integer NOT NULL,
    acceptance_criteria_params json NOT NULL,
    created_date timestamp without time zone NOT NULL,
    created_by character varying(255) NOT NULL,
    modified_date timestamp without time zone NOT NULL,
    modified_by character varying(255) NOT NULL
);


ALTER TABLE gov_schema.conditions OWNER TO postgres;

--
-- Name: data_kinds; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.data_kinds (
    id integer NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE gov_schema.data_kinds OWNER TO postgres;

--
-- Name: data_kinds_validation_kinds; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.data_kinds_validation_kinds (
    validation_kind_id integer NOT NULL,
    data_kind_id integer NOT NULL
);


ALTER TABLE gov_schema.data_kinds_validation_kinds OWNER TO postgres;

--
-- Name: data_types; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.data_types (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    data_kind_id integer NOT NULL
);


ALTER TABLE gov_schema.data_types OWNER TO postgres;

--
-- Name: databasechangelog; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.databasechangelog (
    id character varying(255) NOT NULL,
    author character varying(255) NOT NULL,
    filename character varying(255) NOT NULL,
    dateexecuted timestamp without time zone NOT NULL,
    orderexecuted integer NOT NULL,
    exectype character varying(10) NOT NULL,
    md5sum character varying(35),
    description character varying(255),
    comments character varying(255),
    tag character varying(255),
    liquibase character varying(20),
    contexts character varying(255),
    labels character varying(255),
    deployment_id character varying(10)
);


ALTER TABLE gov_schema.databasechangelog OWNER TO postgres;

--
-- Name: databasechangeloglock; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.databasechangeloglock (
    id integer NOT NULL,
    locked boolean NOT NULL,
    lockgranted timestamp without time zone,
    lockedby character varying(255)
);


ALTER TABLE gov_schema.databasechangeloglock OWNER TO postgres;

--
-- Name: databases; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.databases (
    id uuid NOT NULL,
    database_type character varying,
    host character varying,
    port integer
);


ALTER TABLE gov_schema.databases OWNER TO postgres;

--
-- Name: dataset; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.dataset (
    dataset_id uuid NOT NULL,
    icon character varying(255) NOT NULL
);


ALTER TABLE gov_schema.dataset OWNER TO postgres;

--
-- Name: datasets; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.datasets (
    id uuid NOT NULL,
    icon character varying
);


ALTER TABLE gov_schema.datasets OWNER TO postgres;

--
-- Name: distributions; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.distributions (
    id uuid NOT NULL,
    download_url character varying,
    access_url character varying,
    media_type integer,
    format integer,
    conforms_to character varying,
    checksum_value character varying,
    checksum_algorithm character varying,
    compress_format integer,
    package_format integer,
    dataset uuid,
    type character varying,
    record_title character varying,
    record_description character varying,
    record_issued timestamp without time zone DEFAULT now() NOT NULL,
    record_modified timestamp without time zone,
    byte_size bigint,
    record_summary character varying,
    record_modifier uuid,
    record_modifier_name character varying,
    record_modifier_email character varying,
    record_modifier_type character varying,
    owner_email character varying,
    owner_type character varying,
    upload_id uuid,
    upload_type character varying
);


ALTER TABLE gov_schema.distributions OWNER TO postgres;

--
-- Name: experiment_processes; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.experiment_processes (
    id uuid NOT NULL,
    experiment_id character varying
);


ALTER TABLE gov_schema.experiment_processes OWNER TO postgres;

--
-- Name: external_systems; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.external_systems (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name character varying(255) NOT NULL,
    external_uri character varying(1000),
    external_identifier character varying(255),
    status character varying(20) DEFAULT 'ACTIVE'::character varying NOT NULL,
    description text,
    last_sync_at timestamp without time zone,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE gov_schema.external_systems OWNER TO postgres;

--
-- Name: format; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.format (
    code character varying(20) NOT NULL,
    image bytea NOT NULL
);


ALTER TABLE gov_schema.format OWNER TO postgres;

--
-- Name: format_seq; Type: SEQUENCE; Schema: gov_schema; Owner: postgres
--

CREATE SEQUENCE gov_schema.format_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gov_schema.format_seq OWNER TO postgres;

--
-- Name: formats; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.formats (
    id integer NOT NULL,
    label character varying,
    resource character varying
);


ALTER TABLE gov_schema.formats OWNER TO postgres;

--
-- Name: glossaries; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.glossaries (
    id uuid NOT NULL,
    title character varying,
    short_description character varying,
    long_description character varying,
    language character varying,
    owner uuid,
    publisher uuid,
    created timestamp without time zone DEFAULT now() NOT NULL,
    modifier uuid,
    modified timestamp without time zone,
    access_rights integer,
    owner_name character varying,
    publisher_name character varying,
    publisher_email character varying,
    publisher_type character varying,
    modifier_name character varying,
    modifier_email character varying,
    modifier_type character varying,
    owner_email character varying,
    owner_type character varying,
    deleted boolean,
    origin character varying(20) DEFAULT 'LOCAL'::character varying NOT NULL,
    external_system_id uuid
);


ALTER TABLE gov_schema.glossaries OWNER TO postgres;

--
-- Name: governed_resources; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.governed_resources (
    id uuid NOT NULL,
    title character varying,
    description character varying,
    language character varying,
    creator uuid,
    created timestamp without time zone,
    modified timestamp without time zone,
    publisher uuid,
    owner uuid,
    issued timestamp without time zone,
    license integer,
    rights integer,
    access_rights integer,
    type character varying,
    quality_samples integer,
    owner_name character varying,
    publisher_name character varying,
    publisher_email character varying,
    publisher_type character varying,
    owner_email character varying,
    owner_type character varying,
    deleted boolean,
    score numeric(5,2)
);


ALTER TABLE gov_schema.governed_resources OWNER TO postgres;

--
-- Name: language; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.language (
    code character varying(20) NOT NULL
);


ALTER TABLE gov_schema.language OWNER TO postgres;

--
-- Name: languages; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.languages (
    id character varying NOT NULL,
    name character varying
);


ALTER TABLE gov_schema.languages OWNER TO postgres;

--
-- Name: license_seq; Type: SEQUENCE; Schema: gov_schema; Owner: postgres
--

CREATE SEQUENCE gov_schema.license_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gov_schema.license_seq OWNER TO postgres;

--
-- Name: licenses; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.licenses (
    id integer NOT NULL,
    label character varying,
    description character varying,
    resource character varying
);


ALTER TABLE gov_schema.licenses OWNER TO postgres;

--
-- Name: media_type_seq; Type: SEQUENCE; Schema: gov_schema; Owner: postgres
--

CREATE SEQUENCE gov_schema.media_type_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gov_schema.media_type_seq OWNER TO postgres;

--
-- Name: media_types; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.media_types (
    id integer NOT NULL,
    name character varying
);


ALTER TABLE gov_schema.media_types OWNER TO postgres;

--
-- Name: metrics; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.metrics (
    id uuid NOT NULL,
    name character varying(255) NOT NULL,
    created_date timestamp without time zone NOT NULL,
    created_by character varying(255) NOT NULL,
    modified_date timestamp without time zone NOT NULL,
    modified_by character varying(255) NOT NULL
);


ALTER TABLE gov_schema.metrics OWNER TO postgres;

--
-- Name: parameter; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.parameter (
    parameter_id integer NOT NULL,
    parameter_name character varying(25) NOT NULL,
    parameter_desc character varying(250),
    parameter_value character varying(25) NOT NULL,
    parameter_type character varying(25),
    created_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by character varying(255) DEFAULT 'defaultCreated'::character varying NOT NULL,
    modified_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    modified_by character varying(255) DEFAULT 'defaultModified'::character varying NOT NULL,
    parameter_editable boolean,
    parameter_visible boolean
);


ALTER TABLE gov_schema.parameter OWNER TO postgres;

--
-- Name: parameter_i18n; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.parameter_i18n (
    parameter_id integer NOT NULL,
    parameter_lang character varying(50) NOT NULL,
    parameter_text character varying(250),
    created_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by character varying(255) DEFAULT 'defaultCreator'::character varying NOT NULL,
    modified_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    modified_by character varying(255) DEFAULT 'defaultModified'::character varying NOT NULL
);


ALTER TABLE gov_schema.parameter_i18n OWNER TO postgres;

--
-- Name: parameter_parameter_id_seq; Type: SEQUENCE; Schema: gov_schema; Owner: postgres
--

ALTER TABLE gov_schema.parameter ALTER COLUMN parameter_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME gov_schema.parameter_parameter_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: process_inputs; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.process_inputs (
    process_id uuid NOT NULL,
    resource_id uuid NOT NULL
);


ALTER TABLE gov_schema.process_inputs OWNER TO postgres;

--
-- Name: process_outputs; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.process_outputs (
    process_id uuid NOT NULL,
    resource_id uuid NOT NULL
);


ALTER TABLE gov_schema.process_outputs OWNER TO postgres;

--
-- Name: processes; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.processes (
    id uuid NOT NULL,
    title character varying,
    owner uuid,
    owner_name character varying,
    owner_type character varying,
    create_time timestamp without time zone,
    publisher uuid,
    publisher_name character varying,
    publisher_type character varying,
    publisher_email character varying,
    type character varying
);


ALTER TABLE gov_schema.processes OWNER TO postgres;

--
-- Name: quality_measurements; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.quality_measurements (
    title character varying,
    value character varying,
    generated_at timestamp without time zone,
    was_generated_by uuid,
    resource uuid NOT NULL,
    metric character varying NOT NULL
);


ALTER TABLE gov_schema.quality_measurements OWNER TO postgres;

--
-- Name: resources; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.resources (
    id uuid NOT NULL,
    identifier character varying,
    type character varying,
    catalog uuid,
    record_title character varying,
    record_description character varying,
    record_issued timestamp without time zone DEFAULT now() NOT NULL,
    record_modified timestamp without time zone,
    record_summary character varying,
    record_modifier uuid,
    record_modifier_name character varying,
    record_modifier_email character varying,
    record_modifier_type character varying
);


ALTER TABLE gov_schema.resources OWNER TO postgres;

--
-- Name: rights; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.rights (
    id integer NOT NULL,
    label character varying,
    description character varying,
    resource character varying
);


ALTER TABLE gov_schema.rights OWNER TO postgres;

--
-- Name: rights_seq; Type: SEQUENCE; Schema: gov_schema; Owner: postgres
--

CREATE SEQUENCE gov_schema.rights_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gov_schema.rights_seq OWNER TO postgres;

--
-- Name: rules; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.rules (
    id uuid NOT NULL,
    metric_id uuid NOT NULL,
    resource_id uuid NOT NULL,
    logical_operator character varying(255),
    created_date timestamp without time zone NOT NULL,
    created_by character varying(255) NOT NULL,
    modified_date timestamp without time zone NOT NULL,
    modified_by character varying(255) NOT NULL,
    execution_status character varying(255) DEFAULT 'PENDING'::character varying NOT NULL,
    owner character varying(255) DEFAULT ''::character varying NOT NULL,
    result boolean
);


ALTER TABLE gov_schema.rules OWNER TO postgres;

--
-- Name: structured_distributions; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.structured_distributions (
    id uuid NOT NULL,
    type character varying,
    field_delimiter character varying,
    decimal_delimiter character varying,
    orient_id integer
);


ALTER TABLE gov_schema.structured_distributions OWNER TO postgres;

--
-- Name: tables; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.tables (
    id uuid NOT NULL,
    schema character varying,
    encoding character varying,
    database uuid
);


ALTER TABLE gov_schema.tables OWNER TO postgres;

--
-- Name: term_assignations; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.term_assignations (
    term_id uuid NOT NULL,
    resource_id uuid NOT NULL
);


ALTER TABLE gov_schema.term_assignations OWNER TO postgres;

--
-- Name: term_relations; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.term_relations (
    "from" uuid NOT NULL,
    "to" uuid NOT NULL,
    relation_type character varying NOT NULL
);


ALTER TABLE gov_schema.term_relations OWNER TO postgres;

--
-- Name: terms; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.terms (
    id uuid NOT NULL,
    title character varying,
    short_description character varying,
    long_description character varying,
    language character varying,
    example character varying,
    owner uuid,
    publisher uuid,
    created timestamp without time zone,
    modifier uuid,
    modified timestamp without time zone,
    glossary uuid,
    owner_name character varying,
    publisher_name character varying,
    publisher_email character varying,
    publisher_type character varying,
    modifier_name character varying,
    modifier_email character varying,
    modifier_type character varying,
    owner_email character varying,
    owner_type character varying,
    deleted boolean
);


ALTER TABLE gov_schema.terms OWNER TO postgres;

--
-- Name: validation_kinds; Type: TABLE; Schema: gov_schema; Owner: postgres
--

CREATE TABLE gov_schema.validation_kinds (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    available_parameters json NOT NULL
);


ALTER TABLE gov_schema.validation_kinds OWNER TO postgres;

--
-- Name: acceptance_criteria acceptance_criteria_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.acceptance_criteria
    ADD CONSTRAINT acceptance_criteria_pkey PRIMARY KEY (id);


--
-- Name: access_rights access_rights_label_key; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.access_rights
    ADD CONSTRAINT access_rights_label_key UNIQUE (label);


--
-- Name: access_rights access_rights_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.access_rights
    ADD CONSTRAINT access_rights_pkey PRIMARY KEY (id);


--
-- Name: access_rights access_rights_resource_key; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.access_rights
    ADD CONSTRAINT access_rights_resource_key UNIQUE (resource);


--
-- Name: agent_group_members agent_group_members_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.agent_group_members
    ADD CONSTRAINT agent_group_members_pkey PRIMARY KEY ("group", agent);


--
-- Name: agents agents_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.agents
    ADD CONSTRAINT agents_pkey PRIMARY KEY (id);


--
-- Name: catalogs catalogs_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.catalogs
    ADD CONSTRAINT catalogs_pkey PRIMARY KEY (id);


--
-- Name: categories_glossaries categories_glossaries_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.categories_glossaries
    ADD CONSTRAINT categories_glossaries_pkey PRIMARY KEY (category, glossary_id);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (title);


--
-- Name: categories_resources categories_resources_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.categories_resources
    ADD CONSTRAINT categories_resources_pkey PRIMARY KEY (category, resource_id);


--
-- Name: columns columns_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.columns
    ADD CONSTRAINT columns_pkey PRIMARY KEY (id);


--
-- Name: conditions conditions_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.conditions
    ADD CONSTRAINT conditions_pkey PRIMARY KEY (id);


--
-- Name: data_kinds data_kinds_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.data_kinds
    ADD CONSTRAINT data_kinds_pkey PRIMARY KEY (id);


--
-- Name: data_kinds_validation_kinds data_kinds_validation_kinds_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.data_kinds_validation_kinds
    ADD CONSTRAINT data_kinds_validation_kinds_pkey PRIMARY KEY (validation_kind_id, data_kind_id);


--
-- Name: data_types data_types_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.data_types
    ADD CONSTRAINT data_types_pkey PRIMARY KEY (id);


--
-- Name: databasechangeloglock databasechangeloglock_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.databasechangeloglock
    ADD CONSTRAINT databasechangeloglock_pkey PRIMARY KEY (id);


--
-- Name: databases databases_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.databases
    ADD CONSTRAINT databases_pkey PRIMARY KEY (id);


--
-- Name: dataset dataset_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.dataset
    ADD CONSTRAINT dataset_pkey PRIMARY KEY (dataset_id);


--
-- Name: datasets datasets_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.datasets
    ADD CONSTRAINT datasets_pkey PRIMARY KEY (id);


--
-- Name: distributions distributions_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.distributions
    ADD CONSTRAINT distributions_pkey PRIMARY KEY (id);


--
-- Name: experiment_processes experiment_processes_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.experiment_processes
    ADD CONSTRAINT experiment_processes_pkey PRIMARY KEY (id);


--
-- Name: external_systems external_systems_name_key; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.external_systems
    ADD CONSTRAINT external_systems_name_key UNIQUE (name);


--
-- Name: external_systems external_systems_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.external_systems
    ADD CONSTRAINT external_systems_pkey PRIMARY KEY (id);


--
-- Name: format format_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.format
    ADD CONSTRAINT format_pkey PRIMARY KEY (code);


--
-- Name: formats formats_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.formats
    ADD CONSTRAINT formats_pkey PRIMARY KEY (id);


--
-- Name: glossaries glossaries_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.glossaries
    ADD CONSTRAINT glossaries_pkey PRIMARY KEY (id);


--
-- Name: governed_resources governed_resources_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.governed_resources
    ADD CONSTRAINT governed_resources_pkey PRIMARY KEY (id);


--
-- Name: language language_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.language
    ADD CONSTRAINT language_pkey PRIMARY KEY (code);


--
-- Name: languages languages_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.languages
    ADD CONSTRAINT languages_pkey PRIMARY KEY (id);


--
-- Name: licenses licenses_label_key; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.licenses
    ADD CONSTRAINT licenses_label_key UNIQUE (label);


--
-- Name: licenses licenses_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.licenses
    ADD CONSTRAINT licenses_pkey PRIMARY KEY (id);


--
-- Name: licenses licenses_resource_key; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.licenses
    ADD CONSTRAINT licenses_resource_key UNIQUE (resource);


--
-- Name: media_types media_types_name_key; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.media_types
    ADD CONSTRAINT media_types_name_key UNIQUE (name);


--
-- Name: media_types media_types_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.media_types
    ADD CONSTRAINT media_types_pkey PRIMARY KEY (id);


--
-- Name: metrics metrics_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.metrics
    ADD CONSTRAINT metrics_pkey PRIMARY KEY (id);


--
-- Name: parameter_i18n parameter_i18n_pk; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.parameter_i18n
    ADD CONSTRAINT parameter_i18n_pk PRIMARY KEY (parameter_id, parameter_lang);


--
-- Name: parameter parameter_memo_unique; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.parameter
    ADD CONSTRAINT parameter_memo_unique UNIQUE (parameter_name);


--
-- Name: parameter parameter_pk; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.parameter
    ADD CONSTRAINT parameter_pk PRIMARY KEY (parameter_id);


--
-- Name: process_inputs process_inputs_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.process_inputs
    ADD CONSTRAINT process_inputs_pkey PRIMARY KEY (process_id, resource_id);


--
-- Name: process_outputs process_outputs_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.process_outputs
    ADD CONSTRAINT process_outputs_pkey PRIMARY KEY (process_id, resource_id);


--
-- Name: processes processes_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.processes
    ADD CONSTRAINT processes_pkey PRIMARY KEY (id);


--
-- Name: quality_measurements quality_measurements_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.quality_measurements
    ADD CONSTRAINT quality_measurements_pkey PRIMARY KEY (resource, metric);


--
-- Name: resources resources_identifier_key; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.resources
    ADD CONSTRAINT resources_identifier_key UNIQUE (identifier);


--
-- Name: resources resources_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.resources
    ADD CONSTRAINT resources_pkey PRIMARY KEY (id);


--
-- Name: rights rights_label_key; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.rights
    ADD CONSTRAINT rights_label_key UNIQUE (label);


--
-- Name: rights rights_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.rights
    ADD CONSTRAINT rights_pkey PRIMARY KEY (id);


--
-- Name: rights rights_resource_key; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.rights
    ADD CONSTRAINT rights_resource_key UNIQUE (resource);


--
-- Name: rules rules_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.rules
    ADD CONSTRAINT rules_pkey PRIMARY KEY (id);


--
-- Name: structured_distributions structured_distributions_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.structured_distributions
    ADD CONSTRAINT structured_distributions_pkey PRIMARY KEY (id);


--
-- Name: tables tables_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.tables
    ADD CONSTRAINT tables_pkey PRIMARY KEY (id);


--
-- Name: term_assignations term_assignations_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.term_assignations
    ADD CONSTRAINT term_assignations_pkey PRIMARY KEY (term_id, resource_id);


--
-- Name: term_relations term_relations_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.term_relations
    ADD CONSTRAINT term_relations_pkey PRIMARY KEY ("from", "to", relation_type);


--
-- Name: terms terms_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.terms
    ADD CONSTRAINT terms_pkey PRIMARY KEY (id);


--
-- Name: terms terms_title_glossary_key; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.terms
    ADD CONSTRAINT terms_title_glossary_key UNIQUE (title, glossary);


--
-- Name: validation_kinds validation_kinds_pkey; Type: CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.validation_kinds
    ADD CONSTRAINT validation_kinds_pkey PRIMARY KEY (id);


--
-- Name: idx_access_rights_external_system_id; Type: INDEX; Schema: gov_schema; Owner: postgres
--

CREATE INDEX idx_access_rights_external_system_id ON gov_schema.access_rights USING btree (external_system_id) WHERE (external_system_id IS NOT NULL);


--
-- Name: idx_access_rights_origin; Type: INDEX; Schema: gov_schema; Owner: postgres
--

CREATE INDEX idx_access_rights_origin ON gov_schema.access_rights USING btree (origin);


--
-- Name: idx_categories_external_system_id; Type: INDEX; Schema: gov_schema; Owner: postgres
--

CREATE INDEX idx_categories_external_system_id ON gov_schema.categories USING btree (external_system_id) WHERE (external_system_id IS NOT NULL);


--
-- Name: idx_categories_origin; Type: INDEX; Schema: gov_schema; Owner: postgres
--

CREATE INDEX idx_categories_origin ON gov_schema.categories USING btree (origin);


--
-- Name: idx_external_systems_external_identifier; Type: INDEX; Schema: gov_schema; Owner: postgres
--

CREATE INDEX idx_external_systems_external_identifier ON gov_schema.external_systems USING btree (external_identifier) WHERE (external_identifier IS NOT NULL);


--
-- Name: idx_external_systems_name; Type: INDEX; Schema: gov_schema; Owner: postgres
--

CREATE INDEX idx_external_systems_name ON gov_schema.external_systems USING btree (name);


--
-- Name: idx_external_systems_status; Type: INDEX; Schema: gov_schema; Owner: postgres
--

CREATE INDEX idx_external_systems_status ON gov_schema.external_systems USING btree (status);


--
-- Name: idx_glossaries_external_system_id; Type: INDEX; Schema: gov_schema; Owner: postgres
--

CREATE INDEX idx_glossaries_external_system_id ON gov_schema.glossaries USING btree (external_system_id) WHERE (external_system_id IS NOT NULL);


--
-- Name: idx_glossaries_origin; Type: INDEX; Schema: gov_schema; Owner: postgres
--

CREATE INDEX idx_glossaries_origin ON gov_schema.glossaries USING btree (origin);


--
-- Name: agent_group_members agent_group_members_agent_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.agent_group_members
    ADD CONSTRAINT agent_group_members_agent_fkey FOREIGN KEY (agent) REFERENCES gov_schema.agents(id);


--
-- Name: agent_group_members agent_group_members_group_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.agent_group_members
    ADD CONSTRAINT agent_group_members_group_fkey FOREIGN KEY ("group") REFERENCES gov_schema.agents(id);


--
-- Name: catalogs catalogs_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.catalogs
    ADD CONSTRAINT catalogs_id_fkey FOREIGN KEY (id) REFERENCES gov_schema.datasets(id) ON DELETE CASCADE;


--
-- Name: categories_glossaries categories_glossaries_category_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.categories_glossaries
    ADD CONSTRAINT categories_glossaries_category_fkey FOREIGN KEY (category) REFERENCES gov_schema.categories(title);


--
-- Name: categories_glossaries categories_glossaries_glossary_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.categories_glossaries
    ADD CONSTRAINT categories_glossaries_glossary_id_fkey FOREIGN KEY (glossary_id) REFERENCES gov_schema.glossaries(id);


--
-- Name: categories categories_parent_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.categories
    ADD CONSTRAINT categories_parent_fkey FOREIGN KEY (parent) REFERENCES gov_schema.categories(title);


--
-- Name: categories_resources categories_resources_category_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.categories_resources
    ADD CONSTRAINT categories_resources_category_fkey FOREIGN KEY (category) REFERENCES gov_schema.categories(title);


--
-- Name: categories_resources categories_resources_resource_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.categories_resources
    ADD CONSTRAINT categories_resources_resource_id_fkey FOREIGN KEY (resource_id) REFERENCES gov_schema.governed_resources(id) ON DELETE CASCADE;


--
-- Name: columns columns_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.columns
    ADD CONSTRAINT columns_id_fkey FOREIGN KEY (id) REFERENCES gov_schema.governed_resources(id) ON DELETE CASCADE;


--
-- Name: columns columns_structured_distribution_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.columns
    ADD CONSTRAINT columns_structured_distribution_fkey FOREIGN KEY (structured_distribution) REFERENCES gov_schema.structured_distributions(id);


--
-- Name: conditions condition_to_acceptance_criteria; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.conditions
    ADD CONSTRAINT condition_to_acceptance_criteria FOREIGN KEY (acceptance_criteria_id) REFERENCES gov_schema.acceptance_criteria(id);


--
-- Name: conditions condition_to_rule; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.conditions
    ADD CONSTRAINT condition_to_rule FOREIGN KEY (rule_id) REFERENCES gov_schema.rules(id);


--
-- Name: conditions condition_to_validation_kind; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.conditions
    ADD CONSTRAINT condition_to_validation_kind FOREIGN KEY (validation_kind_id) REFERENCES gov_schema.validation_kinds(id);


--
-- Name: data_kinds_validation_kinds data_kind_id_to_data_kind; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.data_kinds_validation_kinds
    ADD CONSTRAINT data_kind_id_to_data_kind FOREIGN KEY (data_kind_id) REFERENCES gov_schema.data_kinds(id);


--
-- Name: data_types data_type_to_data_kind; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.data_types
    ADD CONSTRAINT data_type_to_data_kind FOREIGN KEY (data_kind_id) REFERENCES gov_schema.data_kinds(id);


--
-- Name: databases databases_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.databases
    ADD CONSTRAINT databases_id_fkey FOREIGN KEY (id) REFERENCES gov_schema.distributions(id) ON DELETE CASCADE;


--
-- Name: datasets datasets_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.datasets
    ADD CONSTRAINT datasets_id_fkey FOREIGN KEY (id) REFERENCES gov_schema.resources(id) ON DELETE CASCADE;


--
-- Name: distributions distributions_compress_format_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.distributions
    ADD CONSTRAINT distributions_compress_format_fkey FOREIGN KEY (compress_format) REFERENCES gov_schema.media_types(id);


--
-- Name: distributions distributions_dataset_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.distributions
    ADD CONSTRAINT distributions_dataset_fkey FOREIGN KEY (dataset) REFERENCES gov_schema.datasets(id);


--
-- Name: distributions distributions_format_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.distributions
    ADD CONSTRAINT distributions_format_fkey FOREIGN KEY (format) REFERENCES gov_schema.formats(id);


--
-- Name: distributions distributions_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.distributions
    ADD CONSTRAINT distributions_id_fkey FOREIGN KEY (id) REFERENCES gov_schema.governed_resources(id) ON DELETE CASCADE;


--
-- Name: distributions distributions_media_type_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.distributions
    ADD CONSTRAINT distributions_media_type_fkey FOREIGN KEY (media_type) REFERENCES gov_schema.media_types(id);


--
-- Name: distributions distributions_package_format_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.distributions
    ADD CONSTRAINT distributions_package_format_fkey FOREIGN KEY (package_format) REFERENCES gov_schema.media_types(id);


--
-- Name: experiment_processes experiment_processes_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.experiment_processes
    ADD CONSTRAINT experiment_processes_id_fkey FOREIGN KEY (id) REFERENCES gov_schema.processes(id) ON DELETE CASCADE;


--
-- Name: access_rights fk_access_rights_external_system; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.access_rights
    ADD CONSTRAINT fk_access_rights_external_system FOREIGN KEY (external_system_id) REFERENCES gov_schema.external_systems(id);


--
-- Name: categories fk_categories_external_system; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.categories
    ADD CONSTRAINT fk_categories_external_system FOREIGN KEY (external_system_id) REFERENCES gov_schema.external_systems(id);


--
-- Name: glossaries fk_glossaries_external_system; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.glossaries
    ADD CONSTRAINT fk_glossaries_external_system FOREIGN KEY (external_system_id) REFERENCES gov_schema.external_systems(id);


--
-- Name: glossaries glossaries_access_rights_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.glossaries
    ADD CONSTRAINT glossaries_access_rights_fkey FOREIGN KEY (access_rights) REFERENCES gov_schema.access_rights(id);


--
-- Name: glossaries glossaries_language_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.glossaries
    ADD CONSTRAINT glossaries_language_fkey FOREIGN KEY (language) REFERENCES gov_schema.languages(id);


--
-- Name: governed_resources governed_resources_access_rights_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.governed_resources
    ADD CONSTRAINT governed_resources_access_rights_fkey FOREIGN KEY (access_rights) REFERENCES gov_schema.access_rights(id);


--
-- Name: governed_resources governed_resources_creator_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.governed_resources
    ADD CONSTRAINT governed_resources_creator_fkey FOREIGN KEY (creator) REFERENCES gov_schema.agents(id);


--
-- Name: governed_resources governed_resources_language_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.governed_resources
    ADD CONSTRAINT governed_resources_language_fkey FOREIGN KEY (language) REFERENCES gov_schema.languages(id);


--
-- Name: governed_resources governed_resources_license_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.governed_resources
    ADD CONSTRAINT governed_resources_license_fkey FOREIGN KEY (license) REFERENCES gov_schema.licenses(id);


--
-- Name: governed_resources governed_resources_rights_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.governed_resources
    ADD CONSTRAINT governed_resources_rights_fkey FOREIGN KEY (rights) REFERENCES gov_schema.rights(id);


--
-- Name: parameter_i18n parameter_i18n_id_fk; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.parameter_i18n
    ADD CONSTRAINT parameter_i18n_id_fk FOREIGN KEY (parameter_id) REFERENCES gov_schema.parameter(parameter_id);


--
-- Name: process_inputs process_inputs_process_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.process_inputs
    ADD CONSTRAINT process_inputs_process_id_fkey FOREIGN KEY (process_id) REFERENCES gov_schema.processes(id) ON DELETE CASCADE;


--
-- Name: process_inputs process_inputs_resource_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.process_inputs
    ADD CONSTRAINT process_inputs_resource_id_fkey FOREIGN KEY (resource_id) REFERENCES gov_schema.governed_resources(id) ON DELETE CASCADE;


--
-- Name: process_outputs process_outputs_process_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.process_outputs
    ADD CONSTRAINT process_outputs_process_id_fkey FOREIGN KEY (process_id) REFERENCES gov_schema.processes(id) ON DELETE CASCADE;


--
-- Name: process_outputs process_outputs_resource_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.process_outputs
    ADD CONSTRAINT process_outputs_resource_id_fkey FOREIGN KEY (resource_id) REFERENCES gov_schema.governed_resources(id) ON DELETE CASCADE;


--
-- Name: quality_measurements quality_measurements_resource_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.quality_measurements
    ADD CONSTRAINT quality_measurements_resource_fkey FOREIGN KEY (resource) REFERENCES gov_schema.governed_resources(id) ON DELETE CASCADE;


--
-- Name: resources resources_catalog_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.resources
    ADD CONSTRAINT resources_catalog_fkey FOREIGN KEY (catalog) REFERENCES gov_schema.catalogs(id);


--
-- Name: resources resources_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.resources
    ADD CONSTRAINT resources_id_fkey FOREIGN KEY (id) REFERENCES gov_schema.governed_resources(id) ON DELETE CASCADE;


--
-- Name: rules rule_to_metric; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.rules
    ADD CONSTRAINT rule_to_metric FOREIGN KEY (metric_id) REFERENCES gov_schema.metrics(id) ON DELETE CASCADE;


--
-- Name: rules rule_to_resource; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.rules
    ADD CONSTRAINT rule_to_resource FOREIGN KEY (resource_id) REFERENCES gov_schema.governed_resources(id) ON DELETE CASCADE;


--
-- Name: structured_distributions structured_distributions_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.structured_distributions
    ADD CONSTRAINT structured_distributions_id_fkey FOREIGN KEY (id) REFERENCES gov_schema.distributions(id) ON DELETE CASCADE;


--
-- Name: tables tables_database_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.tables
    ADD CONSTRAINT tables_database_fkey FOREIGN KEY (database) REFERENCES gov_schema.databases(id);


--
-- Name: tables tables_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.tables
    ADD CONSTRAINT tables_id_fkey FOREIGN KEY (id) REFERENCES gov_schema.structured_distributions(id) ON DELETE CASCADE;


--
-- Name: term_assignations term_assignations_resource_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.term_assignations
    ADD CONSTRAINT term_assignations_resource_id_fkey FOREIGN KEY (resource_id) REFERENCES gov_schema.governed_resources(id) ON DELETE CASCADE;


--
-- Name: term_assignations term_assignations_term_id_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.term_assignations
    ADD CONSTRAINT term_assignations_term_id_fkey FOREIGN KEY (term_id) REFERENCES gov_schema.terms(id);


--
-- Name: term_relations term_relations_from_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.term_relations
    ADD CONSTRAINT term_relations_from_fkey FOREIGN KEY ("from") REFERENCES gov_schema.terms(id) ON DELETE CASCADE;


--
-- Name: term_relations term_relations_to_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.term_relations
    ADD CONSTRAINT term_relations_to_fkey FOREIGN KEY ("to") REFERENCES gov_schema.terms(id) ON DELETE CASCADE;


--
-- Name: terms terms_glossary_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.terms
    ADD CONSTRAINT terms_glossary_fkey FOREIGN KEY (glossary) REFERENCES gov_schema.glossaries(id);


--
-- Name: terms terms_language_fkey; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.terms
    ADD CONSTRAINT terms_language_fkey FOREIGN KEY (language) REFERENCES gov_schema.languages(id);


--
-- Name: data_kinds_validation_kinds validation_kind_id_to_validation_kind; Type: FK CONSTRAINT; Schema: gov_schema; Owner: postgres
--

ALTER TABLE ONLY gov_schema.data_kinds_validation_kinds
    ADD CONSTRAINT validation_kind_id_to_validation_kind FOREIGN KEY (validation_kind_id) REFERENCES gov_schema.validation_kinds(id);


--
-- PostgreSQL database dump complete
--

\unrestrict bdNtcHbaSVLyQMHA4teWzphtcaPZ3cm66kByttEyL7s37hOIPcmwXNz01bqELrA

