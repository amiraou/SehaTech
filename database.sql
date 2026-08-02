--
-- PostgreSQL database dump
--

\restrict t84GlQD6j1fpnlzRJSH0YYkxl5or7RgeaSnbjNdt9vUZgCdZuAyc45aKFI3H4Y2

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-08-02 23:20:14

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
-- TOC entry 232 (class 1255 OID 40981)
-- Name: adduser(uuid, text, text, text); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.adduser(IN p_id uuid, IN p_email text, IN p_pass text, IN p_role text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO "Users" ("Id", "Email", "PasswordHash", "Role")
    VALUES (p_id, p_email, p_pass, p_role);
END;
$$;


ALTER PROCEDURE public.adduser(IN p_id uuid, IN p_email text, IN p_pass text, IN p_role text) OWNER TO postgres;

--
-- TOC entry 233 (class 1255 OID 40982)
-- Name: getuserscount(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.getuserscount() RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    total INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO total
    FROM "Users";

    RETURN total;
END;
$$;


ALTER FUNCTION public.getuserscount() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 221 (class 1259 OID 16445)
-- Name: Admins; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Admins" (
    "Id" uuid NOT NULL
);


ALTER TABLE public."Admins" OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 24629)
-- Name: Bookings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Bookings" (
    "Id" uuid NOT NULL,
    "PatientId" uuid,
    "DoctorId" uuid,
    "BookingDate" date,
    "QueueNumber" integer,
    "Status" character varying(20)
);


ALTER TABLE public."Bookings" OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 24618)
-- Name: DoctorSchedules; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."DoctorSchedules" (
    "Id" uuid NOT NULL,
    "DoctorId" uuid,
    "DayOfWeek" smallint,
    "MaxPatients" integer,
    "IsWorking" boolean
);


ALTER TABLE public."DoctorSchedules" OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 24605)
-- Name: DoctorVerificationFiles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."DoctorVerificationFiles" (
    "Id" uuid NOT NULL,
    "VerificationRequestId" uuid,
    "FileName" text,
    "FilePath" text,
    "UploadedAt" timestamp with time zone
);


ALTER TABLE public."DoctorVerificationFiles" OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 24592)
-- Name: DoctorVerificationRequests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."DoctorVerificationRequests" (
    "Id" uuid NOT NULL,
    "DoctorId" uuid,
    "Status" character(20),
    "RejectionReason" text,
    "SubmittedAt" timestamp with time zone,
    "ReviewedAt" timestamp with time zone
);


ALTER TABLE public."DoctorVerificationRequests" OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16467)
-- Name: Doctors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Doctors" (
    "Id" uuid NOT NULL,
    "ProfileId" uuid,
    "Address" text,
    "SpecialtyId" uuid,
    "LicenseNumber" character varying(100),
    "VerificationStatus" character varying(20)
);


ALTER TABLE public."Doctors" OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 24656)
-- Name: MedicalNotes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."MedicalNotes" (
    "Id" uuid NOT NULL,
    "MedicalRecordId" uuid,
    "DoctorId" uuid,
    "NoteText" text
);


ALTER TABLE public."MedicalNotes" OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 24645)
-- Name: MedicalRecords; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."MedicalRecords" (
    "Id" uuid NOT NULL,
    "PatientId" uuid
);


ALTER TABLE public."MedicalRecords" OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16456)
-- Name: Patients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Patients" (
    "Id" uuid NOT NULL,
    "BirthDate" date,
    "ProfileId" uuid
);


ALTER TABLE public."Patients" OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16432)
-- Name: Profiles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Profiles" (
    "Id" uuid NOT NULL,
    "UserId" uuid,
    "FullName" character varying(255),
    "PhoneNumber" character varying(20),
    "Gender" character varying(10),
    "AvatarPath" text
);


ALTER TABLE public."Profiles" OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 24579)
-- Name: Specialties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Specialties" (
    "Id" uuid NOT NULL,
    "Name" character varying(255),
    "Description" text
);


ALTER TABLE public."Specialties" OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16388)
-- Name: Users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Users" (
    "Id" uuid NOT NULL,
    "Email" character varying(255) NOT NULL,
    "PasswordHash" character varying(500) NOT NULL,
    "Role" character varying(20) NOT NULL
);


ALTER TABLE public."Users" OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 40971)
-- Name: v1; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v1 AS
 SELECT "Id",
    "Email",
    "PasswordHash",
    "Role"
   FROM public."Users"
  WHERE (("Role")::text = 'admin'::text);


ALTER VIEW public.v1 OWNER TO postgres;

--
-- TOC entry 4991 (class 0 OID 16445)
-- Dependencies: 221
-- Data for Name: Admins; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Admins" ("Id") FROM stdin;
\.


--
-- TOC entry 4998 (class 0 OID 24629)
-- Dependencies: 228
-- Data for Name: Bookings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Bookings" ("Id", "PatientId", "DoctorId", "BookingDate", "QueueNumber", "Status") FROM stdin;
\.


--
-- TOC entry 4997 (class 0 OID 24618)
-- Dependencies: 227
-- Data for Name: DoctorSchedules; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."DoctorSchedules" ("Id", "DoctorId", "DayOfWeek", "MaxPatients", "IsWorking") FROM stdin;
\.


--
-- TOC entry 4996 (class 0 OID 24605)
-- Dependencies: 226
-- Data for Name: DoctorVerificationFiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."DoctorVerificationFiles" ("Id", "VerificationRequestId", "FileName", "FilePath", "UploadedAt") FROM stdin;
\.


--
-- TOC entry 4995 (class 0 OID 24592)
-- Dependencies: 225
-- Data for Name: DoctorVerificationRequests; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."DoctorVerificationRequests" ("Id", "DoctorId", "Status", "RejectionReason", "SubmittedAt", "ReviewedAt") FROM stdin;
\.


--
-- TOC entry 4993 (class 0 OID 16467)
-- Dependencies: 223
-- Data for Name: Doctors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Doctors" ("Id", "ProfileId", "Address", "SpecialtyId", "LicenseNumber", "VerificationStatus") FROM stdin;
\.


--
-- TOC entry 5000 (class 0 OID 24656)
-- Dependencies: 230
-- Data for Name: MedicalNotes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."MedicalNotes" ("Id", "MedicalRecordId", "DoctorId", "NoteText") FROM stdin;
\.


--
-- TOC entry 4999 (class 0 OID 24645)
-- Dependencies: 229
-- Data for Name: MedicalRecords; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."MedicalRecords" ("Id", "PatientId") FROM stdin;
\.


--
-- TOC entry 4992 (class 0 OID 16456)
-- Dependencies: 222
-- Data for Name: Patients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Patients" ("Id", "BirthDate", "ProfileId") FROM stdin;
\.


--
-- TOC entry 4990 (class 0 OID 16432)
-- Dependencies: 220
-- Data for Name: Profiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Profiles" ("Id", "UserId", "FullName", "PhoneNumber", "Gender", "AvatarPath") FROM stdin;
\.


--
-- TOC entry 4994 (class 0 OID 24579)
-- Dependencies: 224
-- Data for Name: Specialties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Specialties" ("Id", "Name", "Description") FROM stdin;
\.


--
-- TOC entry 4989 (class 0 OID 16388)
-- Dependencies: 219
-- Data for Name: Users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Users" ("Id", "Email", "PasswordHash", "Role") FROM stdin;
550e8400-e29b-41d4-a716-446655440001	bb@g.com	111111	admin
550e8400-e29b-41d4-a716-446655440000	aa@g.com	222222	manager
93fda635-d6d2-4b9d-b66a-7406caa97ef1	test@test.com	123456	admin
68cb778b-0663-4e25-8f38-47e3447f83cc	testammm@test.com	12345678	admin
\.


--
-- TOC entry 4809 (class 2606 OID 16450)
-- Name: Admins Admins_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Admins"
    ADD CONSTRAINT "Admins_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4823 (class 2606 OID 24634)
-- Name: Bookings Bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Bookings"
    ADD CONSTRAINT "Bookings_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4821 (class 2606 OID 24623)
-- Name: DoctorSchedules DoctorSchedules_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."DoctorSchedules"
    ADD CONSTRAINT "DoctorSchedules_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4819 (class 2606 OID 24610)
-- Name: DoctorVerificationFiles DoctorVerificationFiles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."DoctorVerificationFiles"
    ADD CONSTRAINT "DoctorVerificationFiles_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4817 (class 2606 OID 24599)
-- Name: DoctorVerificationRequests DoctorVerificationRequests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."DoctorVerificationRequests"
    ADD CONSTRAINT "DoctorVerificationRequests_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4813 (class 2606 OID 16474)
-- Name: Doctors Doctors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Doctors"
    ADD CONSTRAINT "Doctors_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4827 (class 2606 OID 24663)
-- Name: MedicalNotes MedicalNotes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."MedicalNotes"
    ADD CONSTRAINT "MedicalNotes_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4825 (class 2606 OID 24650)
-- Name: MedicalRecords MedicalRecords_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."MedicalRecords"
    ADD CONSTRAINT "MedicalRecords_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4811 (class 2606 OID 16461)
-- Name: Patients Patients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Patients"
    ADD CONSTRAINT "Patients_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4807 (class 2606 OID 16437)
-- Name: Profiles Profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Profiles"
    ADD CONSTRAINT "Profiles_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4815 (class 2606 OID 24586)
-- Name: Specialties Specialties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Specialties"
    ADD CONSTRAINT "Specialties_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4805 (class 2606 OID 16396)
-- Name: Users Users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4836 (class 2606 OID 24640)
-- Name: Bookings DoctorId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Bookings"
    ADD CONSTRAINT "DoctorId" FOREIGN KEY ("DoctorId") REFERENCES public."Doctors"("Id");


--
-- TOC entry 4835 (class 2606 OID 24624)
-- Name: DoctorSchedules DoctorId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."DoctorSchedules"
    ADD CONSTRAINT "DoctorId" FOREIGN KEY ("DoctorId") REFERENCES public."Doctors"("Id");


--
-- TOC entry 4833 (class 2606 OID 24600)
-- Name: DoctorVerificationRequests DoctorId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."DoctorVerificationRequests"
    ADD CONSTRAINT "DoctorId" FOREIGN KEY ("DoctorId") REFERENCES public."Doctors"("Id");


--
-- TOC entry 4839 (class 2606 OID 24669)
-- Name: MedicalNotes DoctorId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."MedicalNotes"
    ADD CONSTRAINT "DoctorId" FOREIGN KEY ("DoctorId") REFERENCES public."Doctors"("Id");


--
-- TOC entry 4840 (class 2606 OID 24664)
-- Name: MedicalNotes MedicalRecordId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."MedicalNotes"
    ADD CONSTRAINT "MedicalRecordId" FOREIGN KEY ("MedicalRecordId") REFERENCES public."MedicalRecords"("Id");


--
-- TOC entry 4837 (class 2606 OID 24635)
-- Name: Bookings PatientId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Bookings"
    ADD CONSTRAINT "PatientId" FOREIGN KEY ("PatientId") REFERENCES public."Patients"("Id");


--
-- TOC entry 4838 (class 2606 OID 24651)
-- Name: MedicalRecords PatientId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."MedicalRecords"
    ADD CONSTRAINT "PatientId" FOREIGN KEY ("PatientId") REFERENCES public."Patients"("Id");


--
-- TOC entry 4829 (class 2606 OID 16451)
-- Name: Admins ProfileId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Admins"
    ADD CONSTRAINT "ProfileId" FOREIGN KEY ("Id") REFERENCES public."Profiles"("Id") NOT VALID;


--
-- TOC entry 4831 (class 2606 OID 16475)
-- Name: Doctors ProfileId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Doctors"
    ADD CONSTRAINT "ProfileId" FOREIGN KEY ("ProfileId") REFERENCES public."Profiles"("Id");


--
-- TOC entry 4830 (class 2606 OID 16462)
-- Name: Patients ProfileId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Patients"
    ADD CONSTRAINT "ProfileId" FOREIGN KEY ("ProfileId") REFERENCES public."Profiles"("Id");


--
-- TOC entry 4832 (class 2606 OID 24587)
-- Name: Doctors SpecialtyId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Doctors"
    ADD CONSTRAINT "SpecialtyId" FOREIGN KEY ("SpecialtyId") REFERENCES public."Specialties"("Id") NOT VALID;


--
-- TOC entry 4828 (class 2606 OID 32771)
-- Name: Profiles UserId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Profiles"
    ADD CONSTRAINT "UserId" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") NOT VALID;


--
-- TOC entry 4834 (class 2606 OID 24613)
-- Name: DoctorVerificationFiles VerificationRequestId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."DoctorVerificationFiles"
    ADD CONSTRAINT "VerificationRequestId" FOREIGN KEY ("VerificationRequestId") REFERENCES public."DoctorVerificationRequests"("Id") NOT VALID;


-- Completed on 2026-08-02 23:20:14

--
-- PostgreSQL database dump complete
--

\unrestrict t84GlQD6j1fpnlzRJSH0YYkxl5or7RgeaSnbjNdt9vUZgCdZuAyc45aKFI3H4Y2

