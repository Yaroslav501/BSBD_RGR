--
-- PostgreSQL database cluster dump
--

\restrict AugPrxAxwDqz57mCjuJPlrFKa2QGR58Dn1RKgejv94HpppXfDm1nqihaZliCfww

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE app_owner;
ALTER ROLE app_owner WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE app_reader;
ALTER ROLE app_reader WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE app_writer;
ALTER ROLE app_writer WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE auditor;
ALTER ROLE auditor WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE ddl_admin;
ALTER ROLE ddl_admin WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE dml_admin;
ALTER ROLE dml_admin WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE grade_function_owner;
ALTER ROLE grade_function_owner WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE security_admin;
ALTER ROLE security_admin WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE student_access;
ALTER ROLE student_access WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE student_sokolov;
ALTER ROLE student_sokolov WITH NOSUPERUSER NOINHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE teacher_access;
ALTER ROLE teacher_access WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE teacher_zakharov;
ALTER ROLE teacher_zakharov WITH NOSUPERUSER NOINHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE test_auditor;
ALTER ROLE test_auditor WITH NOSUPERUSER NOINHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE test_ddl_admin;
ALTER ROLE test_ddl_admin WITH NOSUPERUSER NOINHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE test_dml_admin;
ALTER ROLE test_dml_admin WITH NOSUPERUSER NOINHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE test_reader;
ALTER ROLE test_reader WITH NOSUPERUSER NOINHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE test_security_admin;
ALTER ROLE test_security_admin WITH NOSUPERUSER NOINHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE test_writer;
ALTER ROLE test_writer WITH NOSUPERUSER NOINHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS;

--
-- User Configurations
--


--
-- Role memberships
--

GRANT app_owner TO ddl_admin WITH INHERIT FALSE GRANTED BY postgres;
GRANT app_owner TO security_admin WITH INHERIT FALSE GRANTED BY postgres;
GRANT app_reader TO app_writer WITH INHERIT TRUE GRANTED BY postgres;
GRANT app_reader TO student_access WITH INHERIT TRUE GRANTED BY postgres;
GRANT app_reader TO student_sokolov WITH INHERIT FALSE GRANTED BY postgres;
GRANT app_reader TO teacher_access WITH INHERIT TRUE GRANTED BY postgres;
GRANT app_reader TO test_reader WITH INHERIT FALSE GRANTED BY postgres;
GRANT app_writer TO teacher_zakharov WITH INHERIT FALSE GRANTED BY postgres;
GRANT app_writer TO test_writer WITH INHERIT FALSE GRANTED BY postgres;
GRANT auditor TO test_auditor WITH INHERIT FALSE GRANTED BY postgres;
GRANT ddl_admin TO test_ddl_admin WITH INHERIT FALSE GRANTED BY postgres;
GRANT dml_admin TO test_dml_admin WITH INHERIT FALSE GRANTED BY postgres;
GRANT security_admin TO test_security_admin WITH INHERIT FALSE GRANTED BY postgres;
GRANT student_access TO student_sokolov WITH INHERIT FALSE GRANTED BY postgres;
GRANT teacher_access TO teacher_zakharov WITH INHERIT FALSE GRANTED BY postgres;




\unrestrict AugPrxAxwDqz57mCjuJPlrFKa2QGR58Dn1RKgejv94HpppXfDm1nqihaZliCfww

--
-- PostgreSQL database cluster dump complete
--

--
-- PostgreSQL database dump
--

\restrict 10z06HAwgdDMFFS3G149b5xTjeKcOFXl5LWTMS1tQhlBonXIpWHIkx5JIrhnMvk

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-12-02 11:58:43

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
-- TOC entry 5466 (class 1262 OID 19076)
-- Name: L1; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE "L1" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'Russian_Russia.1251';


ALTER DATABASE "L1" OWNER TO postgres;

\unrestrict 10z06HAwgdDMFFS3G149b5xTjeKcOFXl5LWTMS1tQhlBonXIpWHIkx5JIrhnMvk
\connect "L1"
\restrict 10z06HAwgdDMFFS3G149b5xTjeKcOFXl5LWTMS1tQhlBonXIpWHIkx5JIrhnMvk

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
-- TOC entry 5467 (class 0 OID 0)
-- Dependencies: 5466
-- Name: DATABASE "L1"; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON DATABASE "L1" IS 'БД для первой лабы по БСБД';


--
-- TOC entry 10 (class 2615 OID 19115)
-- Name: app; Type: SCHEMA; Schema: -; Owner: app_owner
--

CREATE SCHEMA app;


ALTER SCHEMA app OWNER TO app_owner;

--
-- TOC entry 9 (class 2615 OID 19117)
-- Name: audit; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA audit;


ALTER SCHEMA audit OWNER TO postgres;

--
-- TOC entry 7 (class 2615 OID 19116)
-- Name: ref; Type: SCHEMA; Schema: -; Owner: app_owner
--

CREATE SCHEMA ref;


ALTER SCHEMA ref OWNER TO app_owner;

--
-- TOC entry 8 (class 2615 OID 19118)
-- Name: stg; Type: SCHEMA; Schema: -; Owner: app_owner
--

CREATE SCHEMA stg;


ALTER SCHEMA stg OWNER TO app_owner;

--
-- TOC entry 2 (class 3079 OID 19077)
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- TOC entry 5473 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- TOC entry 325 (class 1255 OID 19506)
-- Name: delete_grade(bigint); Type: FUNCTION; Schema: app; Owner: grade_function_owner
--

CREATE FUNCTION app.delete_grade(p_grade_id bigint) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
DECLARE
    v_params JSONB;
    v_grade_type VARCHAR(30);
    v_segment_id BIGINT;
    v_deleted INTEGER;
BEGIN
    -- Проверка временной привилегии JIT
    IF NOT app.temp_privilege_allowed('delete_grade') THEN
        RAISE EXCEPTION
            'Временная привилегия отсутствует или срок её действия истёк'
            USING ERRCODE = '42501';
    END IF;

    BEGIN
        v_params := jsonb_build_object('grade_id', p_grade_id);

        -- Проверка идентификатора оценки
        IF p_grade_id IS NULL OR p_grade_id <= 0 THEN
            PERFORM audit.log_function_call(
                'app.delete_grade', session_user, v_params,
                false, 'Некорректный идентификатор оценки'
            );

            RETURN 'Ошибка: некорректный идентификатор оценки';
        END IF;

        -- Проверка принадлежности оценки сегменту
        SELECT grade_type, segment_id
        INTO v_grade_type, v_segment_id
        FROM app.grades
        WHERE grade_id = p_grade_id
          AND app.segment_allowed(segment_id);

        IF NOT FOUND THEN
            PERFORM audit.log_function_call(
                'app.delete_grade', session_user, v_params,
                false, 'Оценка не найдена или нет доступа'
            );

            RETURN 'Ошибка: оценка не найдена или нет доступа';
        END IF;

        -- Запрет удаления итоговых оценок
        IF v_grade_type = 'final' THEN
            PERFORM audit.log_function_call(
                'app.delete_grade', session_user, v_params,
                false, 'Удаление итоговой оценки запрещено'
            );

            RETURN 'Ошибка: удаление итоговой оценки запрещено';
        END IF;

        -- Удаление с повторной проверкой доступа
        DELETE FROM app.grades
        WHERE grade_id = p_grade_id
          AND segment_id = v_segment_id
          AND grade_type <> 'final'
          AND app.segment_allowed(segment_id)
          AND app.temp_privilege_allowed('delete_grade');

        GET DIAGNOSTICS v_deleted = ROW_COUNT;

        IF v_deleted = 0 THEN
            PERFORM audit.log_function_call(
                'app.delete_grade', session_user, v_params,
                false, 'Оценка не удалена'
            );

            RETURN 'Ошибка: оценка не удалена';
        END IF;

        -- Аудит успешного удаления
        PERFORM audit.log_function_call(
            'app.delete_grade', session_user, v_params,
            true, NULL
        );

        RETURN 'Оценка успешно удалена';

    EXCEPTION
        WHEN OTHERS THEN
            PERFORM audit.log_function_call(
                'app.delete_grade', session_user, v_params,
                false, SQLERRM
            );

            RETURN 'Ошибка: ' || SQLERRM;
    END;
END;
$$;


ALTER FUNCTION app.delete_grade(p_grade_id bigint) OWNER TO grade_function_owner;

--
-- TOC entry 327 (class 1255 OID 19508)
-- Name: enroll_student(bigint, bigint); Type: FUNCTION; Schema: app; Owner: app_owner
--

CREATE FUNCTION app.enroll_student(p_student_id bigint, p_course_offering_id bigint) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
DECLARE
    v_params jsonb;
    v_student_group bigint;
    v_student_status varchar(30);
    v_student_segment bigint;
    v_offering_group bigint;
    v_offering_segment bigint;
BEGIN
    v_params := jsonb_build_object(
        'student_id', p_student_id,
        'course_offering_id', p_course_offering_id
    );

    if p_student_id is null or p_student_id <= 0
    or p_course_offering_id is null or p_course_offering_id <= 0 then
        perform audit.log_function_call(
            'app.enroll_student', session_user, v_params,
            false, 'Некорректные идентификаторы');
        return 'Ошибка: некорректные идентификаторы';
    end if;

    select group_id, status, segment_id
    into v_student_group, v_student_status, v_student_segment
    from app.students
    where student_id = p_student_id
      and app.segment_allowed(segment_id);

    if not found then
        perform audit.log_function_call(
            'app.enroll_student', session_user, v_params,
            false, 'Студент не найден или нет доступа');
        return 'Ошибка: студент не найден или нет доступа';
    end if;

    if v_student_status <> 'active' then
        perform audit.log_function_call(
            'app.enroll_student', session_user, v_params,
            false, 'Студент не имеет активного статуса');
        return 'Ошибка: студент не имеет активного статуса';
    end if;

    select group_id, segment_id
    into v_offering_group, v_offering_segment
    from app.course_offerings
    where course_offering_id = p_course_offering_id
      and app.segment_allowed(segment_id);

    if not found then
        perform audit.log_function_call(
            'app.enroll_student', session_user, v_params,
            false, 'Проведение дисциплины не найдено или нет доступа');
        return 'Ошибка: проведение дисциплины не найдено или нет доступа';
    end if;

    if v_student_segment <> v_offering_segment then
        perform audit.log_function_call(
            'app.enroll_student', session_user, v_params,
            false, 'Разные сегменты');
        return 'Ошибка: студент и дисциплина относятся к разным сегментам';
    end if;

    if v_student_group <> v_offering_group then
        perform audit.log_function_call(
            'app.enroll_student', session_user, v_params,
            false, 'Разные учебные группы');
        return 'Ошибка: студент относится к другой учебной группе';
    end if;

    if exists (
        select 1 from app.enrollments
        where student_id = p_student_id
          and course_offering_id = p_course_offering_id
          and segment_id = v_student_segment
    ) then
        perform audit.log_function_call(
            'app.enroll_student', session_user, v_params,
            false, 'Студент уже записан');
        return 'Ошибка: студент уже записан на данное проведение дисциплины';
    end if;

    insert into app.enrollments (
        course_offering_id, student_id, status, segment_id
    )
    values (
        p_course_offering_id, p_student_id, 'active', v_student_segment
    );

    perform audit.log_function_call(
        'app.enroll_student', session_user, v_params,
        true, null);

    return 'Студент успешно записан на дисциплину';

EXCEPTION
    WHEN unique_violation THEN
        perform audit.log_function_call(
            'app.enroll_student', session_user, v_params,
            false, 'Студент уже записан');
        return 'Ошибка: студент уже записан на данное проведение дисциплины';

    WHEN OTHERS THEN
        perform audit.log_function_call(
            'app.enroll_student', session_user, v_params,
            false, SQLERRM);
        return 'Ошибка: ' || SQLERRM;
END;
$$;


ALTER FUNCTION app.enroll_student(p_student_id bigint, p_course_offering_id bigint) OWNER TO app_owner;

--
-- TOC entry 323 (class 1255 OID 20485)
-- Name: protect_final_grade(); Type: FUNCTION; Schema: app; Owner: app_owner
--

CREATE FUNCTION app.protect_final_grade() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
BEGIN
    IF OLD.grade_type = 'final'
       AND NEW.grade_type IS DISTINCT FROM 'final' THEN

        RAISE EXCEPTION
            'Изменение типа итоговой оценки запрещено'
            USING ERRCODE = '23514';
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION app.protect_final_grade() OWNER TO app_owner;

--
-- TOC entry 329 (class 1255 OID 19791)
-- Name: request_temp_privilege(text, integer); Type: FUNCTION; Schema: app; Owner: postgres
--

CREATE FUNCTION app.request_temp_privilege(operation_name text, duration_min integer) RETURNS timestamp with time zone
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
DECLARE
    v_request_time TIMESTAMPTZ;
    v_expires_at TIMESTAMPTZ;
    v_backend_start TIMESTAMPTZ;
    v_caller_role NAME;
BEGIN
    -- Определение действующей роли вызывающего пользователя
    v_caller_role := COALESCE(
        NULLIF(current_setting('role', true), 'none'),
        session_user::text
    );

    -- Проверка роли
    IF v_caller_role IS DISTINCT FROM 'app_writer'
       OR NOT pg_has_role(session_user, 'app_writer', 'SET')
    THEN
        RAISE EXCEPTION 'Запрос временной привилегии запрещён'
            USING ERRCODE = '42501';
    END IF;

    -- Проверка разрешённой операции
    IF operation_name IS DISTINCT FROM 'delete_grade' THEN
        RAISE EXCEPTION 'Запрошенная операция не разрешена'
            USING ERRCODE = '42501';
    END IF;

    -- Проверка продолжительности
    IF duration_min IS NULL OR duration_min <= 0 THEN
        RAISE EXCEPTION 'Некорректный срок действия привилегии'
            USING ERRCODE = '22023';
    END IF;

    -- Определение начала текущего сеанса
    SELECT backend_start
    INTO STRICT v_backend_start
    FROM pg_catalog.pg_stat_activity
    WHERE pid = pg_backend_pid();

    -- Расчёт времени действия привилегии
    v_request_time := clock_timestamp();

    v_expires_at := v_request_time
        + make_interval(mins => duration_min);

    -- Регистрация выданной привилегии
    INSERT INTO audit.temp_access_log (
        request_time,
        caller_role,
        operation,
        expires_at,
        caller_login,
        backend_pid,
        backend_start
    )
    VALUES (
        v_request_time,
        v_caller_role,
        operation_name,
        v_expires_at,
        session_user,
        pg_backend_pid(),
        v_backend_start
    );

    -- Установка GUC на уровне сеанса
    PERFORM set_config(
        'app.temp_privilege_until',
        v_expires_at::text,
        false
    );

    RETURN v_expires_at;
END;
$$;


ALTER FUNCTION app.request_temp_privilege(operation_name text, duration_min integer) OWNER TO postgres;

--
-- TOC entry 321 (class 1255 OID 19681)
-- Name: segment_allowed(bigint); Type: FUNCTION; Schema: app; Owner: app_owner
--

CREATE FUNCTION app.segment_allowed(p_segment_id bigint) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
    SELECT EXISTS (
        SELECT 1
        FROM ref.segment_actors a
        JOIN ref.segment_access sa
            ON a.actor_id = sa.actor_id
        WHERE a.login_role = session_user
          AND a.actor_id = NULLIF(
              current_setting('app.actor_id', true), ''
          )::bigint
          AND sa.segment_id = p_segment_id
          AND sa.segment_id = NULLIF(
              current_setting('app.segment_id', true), ''
          )::bigint
    );
$$;


ALTER FUNCTION app.segment_allowed(p_segment_id bigint) OWNER TO app_owner;

--
-- TOC entry 326 (class 1255 OID 19680)
-- Name: set_session_ctx(bigint, bigint); Type: FUNCTION; Schema: app; Owner: app_owner
--

CREATE FUNCTION app.set_session_ctx(p_segment_id bigint, p_actor_id bigint) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
BEGIN

if p_segment_id is null or p_segment_id <= 0
or p_actor_id is null or p_actor_id <= 0 then
    raise exception 'Неверный идентификатор'
    using errcode = '22023';
end if;

if not exists (
    select 1
    from ref.segment_actors a
    join ref.segment_access sa on a.actor_id = sa.actor_id
    where a.actor_id = p_actor_id
    and a.login_role = session_user
    and sa.segment_id = p_segment_id
) then
    raise exception 'Нет доступа к выбранному сегменту'
    using errcode = '42501';
end if;

perform set_config('app.segment_id', p_segment_id::text, true);
perform set_config('app.actor_id', p_actor_id::text, true);

return 'Контекст установлен';

END;
$$;


ALTER FUNCTION app.set_session_ctx(p_segment_id bigint, p_actor_id bigint) OWNER TO app_owner;

--
-- TOC entry 330 (class 1255 OID 19792)
-- Name: temp_privilege_allowed(text); Type: FUNCTION; Schema: app; Owner: postgres
--

CREATE FUNCTION app.temp_privilege_allowed(operation_name text) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $_$
DECLARE
    v_expires_at TIMESTAMPTZ;
    v_backend_start TIMESTAMPTZ;
    v_caller_role NAME;
BEGIN
    -- Проверка действующей роли
    v_caller_role := COALESCE(
        NULLIF(current_setting('role', true), 'none'),
        session_user::text
    );

    IF v_caller_role IS DISTINCT FROM 'app_writer'
       OR NOT pg_has_role(session_user, 'app_writer', 'SET')
    THEN
        RETURN false;
    END IF;

    -- Получение срока действия из GUC
    BEGIN
        v_expires_at := NULLIF(
            current_setting('app.temp_privilege_until', true),
            ''
        )::TIMESTAMPTZ;
    EXCEPTION
        WHEN data_exception THEN
            RETURN false;
    END;

    -- Проверка срока действия привилегии
    IF v_expires_at IS NULL
       OR v_expires_at <= clock_timestamp()
    THEN
        RETURN false;
    END IF;

    -- Определение начала текущего сеанса
    SELECT backend_start
    INTO STRICT v_backend_start
    FROM pg_catalog.pg_stat_activity
    WHERE pid = pg_backend_pid();

    -- Проверка привилегии по защищённому журналу
    RETURN EXISTS (
        SELECT 1
        FROM audit.temp_access_log AS l
        WHERE l.caller_role = v_caller_role
          AND l.caller_login = session_user
          AND l.operation = $1
          AND l.backend_pid = pg_backend_pid()
          AND l.backend_start = v_backend_start
          AND l.expires_at = v_expires_at
          AND l.expires_at > clock_timestamp()
    );
END;
$_$;


ALTER FUNCTION app.temp_privilege_allowed(operation_name text) OWNER TO postgres;

--
-- TOC entry 322 (class 1255 OID 19505)
-- Name: update_person_contacts(bigint, text, text); Type: FUNCTION; Schema: app; Owner: app_owner
--

CREATE FUNCTION app.update_person_contacts(p_person_id bigint, p_phone text, p_email text) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $_$
DECLARE
    v_params jsonb;
    v_segment_id bigint;
    v_updated integer;
BEGIN

v_params := jsonb_build_object(
    'person_id', p_person_id,
    'phone', p_phone,
    'email', p_email
);

if p_person_id is null or p_person_id <= 0 then
    perform audit.log_function_call(
        'app.update_person_contacts',session_user,v_params,
        false,'Некорректный идентификатор пользователя');
    return 'Ошибка: некорректный идентификатор пользователя';
end if;

if p_phone is not null
and p_phone !~ '^[0-9+() -]{5,20}$' then
    perform audit.log_function_call(
        'app.update_person_contacts',session_user,v_params,
        false,'Некорректный формат телефона');
    return 'Ошибка: некорректный формат телефона';
end if;

if p_email is not null
and p_email !~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' then
    perform audit.log_function_call(
        'app.update_person_contacts',session_user,v_params,
        false,'Некорректный формат email');
    return 'Ошибка: некорректный формат email';
end if;

select segment_id into v_segment_id
from app.personal_files
where person_id = p_person_id
and app.segment_allowed(segment_id);

if not found then
    perform audit.log_function_call(
        'app.update_person_contacts',session_user,v_params,
        false,'Персональное дело не найдено или нет доступа');
    return 'Ошибка: персональное дело не найдено или нет доступа';
end if;

begin
    update app.personal_files
    set phone = p_phone, email = p_email
    where person_id = p_person_id
    and segment_id = v_segment_id
    and app.segment_allowed(segment_id);

    get diagnostics v_updated = ROW_COUNT;

exception
    when unique_violation then
        perform audit.log_function_call(
            'app.update_person_contacts',session_user,v_params,
            false,'Указанный email уже используется');
        return 'Ошибка: указанный email уже используется';
end;

if v_updated = 0 then
    perform audit.log_function_call(
        'app.update_person_contacts',session_user,v_params,
        false,'Данные не изменены');
    return 'Ошибка: данные не изменены';
end if;

perform audit.log_function_call(
    'app.update_person_contacts',session_user,v_params,
    true,null);

return 'Контактные данные успешно обновлены';

END;
$_$;


ALTER FUNCTION app.update_person_contacts(p_person_id bigint, p_phone text, p_email text) OWNER TO app_owner;

--
-- TOC entry 328 (class 1255 OID 19772)
-- Name: backup_audit_logs(integer); Type: FUNCTION; Schema: audit; Owner: postgres
--

CREATE FUNCTION audit.backup_audit_logs(days_interval integer) RETURNS bigint
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'audit', 'pg_temp'
    AS $$
DECLARE
    v_cutoff TIMESTAMPTZ;
    v_moved_count BIGINT;
BEGIN
    -- Проверяем переданный интервал
    IF days_interval IS NULL OR days_interval <= 0 THEN
        RAISE EXCEPTION
            'Количество дней должно быть положительным числом';
    END IF;

    -- Определяем дату, до которой архивируем события
    v_cutoff := clock_timestamp()
                - make_interval(days => days_interval);

    -- Переносим старые события в архив
    WITH moved_rows AS (
        DELETE FROM audit.row_change_log
        WHERE changed_at < v_cutoff
        RETURNING
            change_id,
            changed_at,
            username,
            table_schema,
            table_name,
            operation,
            row_id,
            old_data,
            new_data
    )
    INSERT INTO audit.row_change_log_archive (
        change_id,
        changed_at,
        username,
        table_schema,
        table_name,
        operation,
        row_id,
        old_data,
        new_data
    )
    SELECT
        change_id,
        changed_at,
        username,
        table_schema,
        table_name,
        operation,
        row_id,
        old_data,
        new_data
    FROM moved_rows;

    -- Получаем количество перенесённых событий
    GET DIAGNOSTICS v_moved_count = ROW_COUNT;

    RETURN v_moved_count;
END;
$$;


ALTER FUNCTION audit.backup_audit_logs(days_interval integer) OWNER TO postgres;

--
-- TOC entry 332 (class 1255 OID 19400)
-- Name: log_change(); Type: FUNCTION; Schema: audit; Owner: postgres
--

CREATE FUNCTION audit.log_change() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
DECLARE
    v_old_data jsonb;
    v_new_data jsonb;
    v_row_id text;
BEGIN
    -- Исключаем обновления без изменения данных
    IF TG_OP = 'UPDATE'
       AND OLD IS NOT DISTINCT FROM NEW THEN
        RETURN NEW;
    END IF;

    -- Получаем исходные данные строки
    IF TG_OP = 'INSERT' THEN
        v_new_data := to_jsonb(NEW);
        v_row_id := v_new_data ->> TG_ARGV[0];

    ELSIF TG_OP = 'UPDATE' THEN
        v_old_data := to_jsonb(OLD);
        v_new_data := to_jsonb(NEW);
        v_row_id := v_new_data ->> TG_ARGV[0];

    ELSIF TG_OP = 'DELETE' THEN
        v_old_data := to_jsonb(OLD);
        v_row_id := v_old_data ->> TG_ARGV[0];
    END IF;

    -- Маскируем чувствительные данные
    v_old_data := audit.mask_sensitive_data(v_old_data);
    v_new_data := audit.mask_sensitive_data(v_new_data);

    -- Основной журнал
    INSERT INTO audit.change_log (
        username,
        table_schema,
        table_name,
        operation,
        row_id,
        old_data,
        new_data
    )
    VALUES (
        session_user,
        TG_TABLE_SCHEMA,
        TG_TABLE_NAME,
        TG_OP,
        v_row_id,
        v_old_data,
        v_new_data
    );

    -- Дополнительный журнал ЛР4
    IF TG_OP IN ('UPDATE', 'DELETE') THEN
        INSERT INTO audit.row_change_log (
            username,
            table_schema,
            table_name,
            operation,
            row_id,
            old_data,
            new_data
        )
        VALUES (
            session_user,
            TG_TABLE_SCHEMA,
            TG_TABLE_NAME,
            TG_OP,
            v_row_id,
            v_old_data,
            v_new_data
        );
    END IF;

    RETURN COALESCE(NEW, OLD);
END;
$$;


ALTER FUNCTION audit.log_change() OWNER TO postgres;

--
-- TOC entry 324 (class 1255 OID 19504)
-- Name: log_function_call(text, text, jsonb, boolean, text); Type: FUNCTION; Schema: audit; Owner: postgres
--

CREATE FUNCTION audit.log_function_call(p_function_name text, p_caller_role text, p_input_params jsonb, p_success boolean, p_error_message text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
BEGIN
    INSERT INTO audit.function_calls (
        call_time,
        function_name,
        caller_role,
        input_params,
        success,
        error_message
    )
    VALUES (
        clock_timestamp(),
        p_function_name,
        p_caller_role,
        audit.mask_sensitive_data(p_input_params),
        p_success,
        audit.sanitize_error_message(p_error_message)
    );
END;
$$;


ALTER FUNCTION audit.log_function_call(p_function_name text, p_caller_role text, p_input_params jsonb, p_success boolean, p_error_message text) OWNER TO postgres;

--
-- TOC entry 308 (class 1255 OID 19404)
-- Name: log_login(); Type: FUNCTION; Schema: audit; Owner: postgres
--

CREATE FUNCTION audit.log_login() RETURNS event_trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog', 'audit'
    AS $$
BEGIN
    iF pg_is_in_recovery() THEN
        RETURN;
    END IF;

    INSERT INTO audit.login_log (
        login_time,
        username,
        client_ip
    )
    VALUES (
        CURRENT_TIMESTAMP,
        session_user,
        inet_client_addr()
    );

EXCEPTION
    WHEN OTHERS THEN
        RAISE WARNING 'Не удалось записать вход пользователя в audit.login_log: %',
            SQLERRM;
END;
$$;


ALTER FUNCTION audit.log_login() OWNER TO postgres;

--
-- TOC entry 331 (class 1255 OID 20498)
-- Name: mask_sensitive_data(jsonb); Type: FUNCTION; Schema: audit; Owner: postgres
--

CREATE FUNCTION audit.mask_sensitive_data(p_data jsonb) RETURNS jsonb
    LANGUAGE sql IMMUTABLE STRICT
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
    SELECT CASE
        WHEN jsonb_typeof(p_data) <> 'object'
        THEN p_data

        ELSE COALESCE(
            (
                SELECT jsonb_object_agg(
                    key,
                    CASE
                        WHEN key IN (
                            'birth_date',
                            'phone',
                            'email',
                            'address',
                            'passport_series',
                            'passport_number',
                            'passport_hash',
                            'student_number',
                            'employee_number',
                            'first_name',
                            'last_name',
                            'middle_name',
                            'full_name',
                            'comment'
                        )
                        AND value <> 'null'::jsonb
                        THEN to_jsonb('***'::text)
                        ELSE value
                    END
                )
                FROM jsonb_each(p_data)
            ),
            '{}'::jsonb
        )
    END;
$$;


ALTER FUNCTION audit.mask_sensitive_data(p_data jsonb) OWNER TO postgres;

--
-- TOC entry 333 (class 1255 OID 20500)
-- Name: sanitize_error_message(text); Type: FUNCTION; Schema: audit; Owner: postgres
--

CREATE FUNCTION audit.sanitize_error_message(p_message text) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
    SELECT CASE
        WHEN p_message IN (
            'Некорректный идентификатор оценки',
            'Оценка не найдена или нет доступа',
            'Удаление итоговой оценки запрещено',
            'Оценка не удалена',
            'Некорректные идентификаторы',
            'Студент не найден или нет доступа',
            'Студент не имеет активного статуса',
            'Проведение дисциплины не найдено или нет доступа',
            'Разные сегменты',
            'Разные учебные группы',
            'Студент уже записан',
            'Некорректный идентификатор пользователя',
            'Некорректный формат телефона',
            'Некорректный формат email',
            'Персональное дело не найдено или нет доступа',
            'Указанный email уже используется',
            'Данные не изменены'
        )
        THEN p_message

        ELSE 'Ошибка выполнения операции'
    END;
$$;


ALTER FUNCTION audit.sanitize_error_message(p_message text) OWNER TO postgres;

--
-- TOC entry 319 (class 1255 OID 19530)
-- Name: validate_semester_trigger(); Type: FUNCTION; Schema: stg; Owner: postgres
--

CREATE FUNCTION stg.validate_semester_trigger() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog'
    AS $$
BEGIN
    IF NEW.semester_number NOT IN (1, 2) THEN
        RAISE EXCEPTION 'Номер семестра должен быть 1 или 2'
            USING ERRCODE = '23514';
    END IF;

    IF NEW.end_date <= NEW.start_date THEN
        RAISE EXCEPTION 'Дата окончания должна быть позже даты начала'
            USING ERRCODE = '23514';
    END IF;

    IF NEW.end_date - NEW.start_date > 200 THEN
        RAISE EXCEPTION 'Продолжительность семестра не должна превышать 200 дней'
            USING ERRCODE = '23514';
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION stg.validate_semester_trigger() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 237 (class 1259 OID 19235)
-- Name: students; Type: TABLE; Schema: app; Owner: app_owner
--

CREATE TABLE app.students (
    student_id bigint NOT NULL,
    student_number character varying(30) NOT NULL,
    group_id bigint NOT NULL,
    admission_date date NOT NULL,
    status character varying(30) NOT NULL,
    segment_id bigint NOT NULL,
    CONSTRAINT chk_students_status CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'academic_leave'::character varying, 'graduated'::character varying, 'expelled'::character varying])::text[])))
);

ALTER TABLE ONLY app.students FORCE ROW LEVEL SECURITY;


ALTER TABLE app.students OWNER TO app_owner;

--
-- TOC entry 5488 (class 0 OID 0)
-- Dependencies: 237
-- Name: TABLE students; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON TABLE app.students IS 'Сведения о студентах образовательного учреждения';


--
-- TOC entry 5489 (class 0 OID 0)
-- Dependencies: 237
-- Name: COLUMN students.student_number; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.students.student_number IS 'Уникальный номер студенческого билета';


--
-- TOC entry 5490 (class 0 OID 0)
-- Dependencies: 237
-- Name: COLUMN students.admission_date; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.students.admission_date IS 'Дата поступления студента';


--
-- TOC entry 5491 (class 0 OID 0)
-- Dependencies: 237
-- Name: COLUMN students.status; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.students.status IS 'Статус студента';


--
-- TOC entry 264 (class 1259 OID 19723)
-- Name: active_students_view; Type: VIEW; Schema: app; Owner: app_owner
--

CREATE VIEW app.active_students_view WITH (security_invoker='true') AS
 SELECT student_id,
    student_number,
    group_id,
    status,
    segment_id
   FROM app.students
  WHERE ((status)::text = 'active'::text)
  WITH CASCADED CHECK OPTION;


ALTER VIEW app.active_students_view OWNER TO app_owner;

--
-- TOC entry 240 (class 1259 OID 19285)
-- Name: course_offerings; Type: TABLE; Schema: app; Owner: app_owner
--

CREATE TABLE app.course_offerings (
    course_offering_id bigint NOT NULL,
    discipline_id bigint NOT NULL,
    teacher_id bigint NOT NULL,
    group_id bigint NOT NULL,
    semester_id bigint NOT NULL,
    control_type character varying(30) NOT NULL,
    segment_id bigint NOT NULL,
    CONSTRAINT chk_course_offerings_control_type CHECK (((control_type)::text = ANY ((ARRAY['exam'::character varying, 'credit'::character varying, 'differentiated_credit'::character varying])::text[])))
);

ALTER TABLE ONLY app.course_offerings FORCE ROW LEVEL SECURITY;


ALTER TABLE app.course_offerings OWNER TO app_owner;

--
-- TOC entry 5496 (class 0 OID 0)
-- Dependencies: 240
-- Name: TABLE course_offerings; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON TABLE app.course_offerings IS 'Сведения о проведении дисциплин для учебных групп';


--
-- TOC entry 5497 (class 0 OID 0)
-- Dependencies: 240
-- Name: COLUMN course_offerings.control_type; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.course_offerings.control_type IS 'Форма контроля';


--
-- TOC entry 239 (class 1259 OID 19284)
-- Name: course_offerings_course_offering_id_seq; Type: SEQUENCE; Schema: app; Owner: app_owner
--

ALTER TABLE app.course_offerings ALTER COLUMN course_offering_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME app.course_offerings_course_offering_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 242 (class 1259 OID 19324)
-- Name: enrollments; Type: TABLE; Schema: app; Owner: app_owner
--

CREATE TABLE app.enrollments (
    enrollment_id bigint NOT NULL,
    course_offering_id bigint NOT NULL,
    student_id bigint NOT NULL,
    enrolled_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status character varying(30) NOT NULL,
    segment_id bigint NOT NULL,
    CONSTRAINT chk_enrollments_status CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'completed'::character varying, 'dropped'::character varying])::text[])))
);

ALTER TABLE ONLY app.enrollments FORCE ROW LEVEL SECURITY;


ALTER TABLE app.enrollments OWNER TO app_owner;

--
-- TOC entry 5500 (class 0 OID 0)
-- Dependencies: 242
-- Name: TABLE enrollments; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON TABLE app.enrollments IS 'Записи студентов на проводимые дисциплины';


--
-- TOC entry 5501 (class 0 OID 0)
-- Dependencies: 242
-- Name: COLUMN enrollments.enrolled_at; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.enrollments.enrolled_at IS 'Дата и время записи студента на дисциплину';


--
-- TOC entry 5502 (class 0 OID 0)
-- Dependencies: 242
-- Name: COLUMN enrollments.status; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.enrollments.status IS 'Статус записи';


--
-- TOC entry 241 (class 1259 OID 19323)
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE; Schema: app; Owner: app_owner
--

ALTER TABLE app.enrollments ALTER COLUMN enrollment_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME app.enrollments_enrollment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 244 (class 1259 OID 19351)
-- Name: grades; Type: TABLE; Schema: app; Owner: app_owner
--

CREATE TABLE app.grades (
    grade_id bigint NOT NULL,
    enrollment_id bigint NOT NULL,
    grade_value integer NOT NULL,
    grade_type character varying(30) NOT NULL,
    graded_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    comment character varying(500),
    segment_id bigint NOT NULL,
    CONSTRAINT chk_grades_type CHECK (((grade_type)::text = ANY ((ARRAY['current'::character varying, 'midterm'::character varying, 'exam'::character varying, 'final'::character varying])::text[]))),
    CONSTRAINT chk_grades_value CHECK (((grade_value >= 2) AND (grade_value <= 5)))
);

ALTER TABLE ONLY app.grades FORCE ROW LEVEL SECURITY;


ALTER TABLE app.grades OWNER TO app_owner;

--
-- TOC entry 5505 (class 0 OID 0)
-- Dependencies: 244
-- Name: TABLE grades; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON TABLE app.grades IS 'Оценки студентов по проводимым дисциплинам';


--
-- TOC entry 5506 (class 0 OID 0)
-- Dependencies: 244
-- Name: COLUMN grades.grade_value; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.grades.grade_value IS 'Оценка по пятибалльной системе';


--
-- TOC entry 5507 (class 0 OID 0)
-- Dependencies: 244
-- Name: COLUMN grades.grade_type; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.grades.grade_type IS 'Тип оценки';


--
-- TOC entry 5508 (class 0 OID 0)
-- Dependencies: 244
-- Name: COLUMN grades.graded_at; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.grades.graded_at IS 'Дата и время выставления оценки';


--
-- TOC entry 5509 (class 0 OID 0)
-- Dependencies: 244
-- Name: COLUMN grades.comment; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.grades.comment IS 'Комментарий преподавателя к оценке';


--
-- TOC entry 265 (class 1259 OID 19727)
-- Name: grade_summary_view; Type: VIEW; Schema: app; Owner: app_owner
--

CREATE VIEW app.grade_summary_view WITH (security_barrier='true', security_invoker='true') AS
 SELECT segment_id,
    count(*) AS grades_count,
    round(avg(grade_value), 2) AS average_grade
   FROM app.grades
  GROUP BY segment_id;


ALTER VIEW app.grade_summary_view OWNER TO app_owner;

--
-- TOC entry 243 (class 1259 OID 19350)
-- Name: grades_grade_id_seq; Type: SEQUENCE; Schema: app; Owner: app_owner
--

ALTER TABLE app.grades ALTER COLUMN grade_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME app.grades_grade_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 236 (class 1259 OID 19217)
-- Name: personal_files; Type: TABLE; Schema: app; Owner: app_owner
--

CREATE TABLE app.personal_files (
    person_id bigint NOT NULL,
    birth_date date NOT NULL,
    phone character varying(20),
    email character varying(150),
    address character varying(250),
    passport_series bytea NOT NULL,
    passport_number bytea NOT NULL,
    passport_hash bytea NOT NULL,
    segment_id bigint NOT NULL
);

ALTER TABLE ONLY app.personal_files FORCE ROW LEVEL SECURITY;


ALTER TABLE app.personal_files OWNER TO app_owner;

--
-- TOC entry 5513 (class 0 OID 0)
-- Dependencies: 236
-- Name: TABLE personal_files; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON TABLE app.personal_files IS 'Личные дела и персональные данные студентов и преподавателей';


--
-- TOC entry 5514 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN personal_files.birth_date; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.personal_files.birth_date IS 'Дата рождения';


--
-- TOC entry 5515 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN personal_files.phone; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.personal_files.phone IS 'Контактный телефон';


--
-- TOC entry 5516 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN personal_files.email; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.personal_files.email IS 'Адрес электронной почты';


--
-- TOC entry 5517 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN personal_files.address; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.personal_files.address IS 'Адрес проживания';


--
-- TOC entry 5518 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN personal_files.passport_series; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.personal_files.passport_series IS 'Серия паспорта в зашифрованном виде';


--
-- TOC entry 5519 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN personal_files.passport_number; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.personal_files.passport_number IS 'Номер паспорта в зашифрованном виде';


--
-- TOC entry 5520 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN personal_files.passport_hash; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.personal_files.passport_hash IS 'Отпечаток серии и номера паспорта';


--
-- TOC entry 235 (class 1259 OID 19209)
-- Name: persons; Type: TABLE; Schema: app; Owner: app_owner
--

CREATE TABLE app.persons (
    person_id bigint NOT NULL,
    last_name character varying(100) NOT NULL,
    first_name character varying(100) NOT NULL,
    middle_name character varying(100),
    segment_id bigint NOT NULL
);

ALTER TABLE ONLY app.persons FORCE ROW LEVEL SECURITY;


ALTER TABLE app.persons OWNER TO app_owner;

--
-- TOC entry 5522 (class 0 OID 0)
-- Dependencies: 235
-- Name: TABLE persons; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON TABLE app.persons IS 'Основные сведения о физических лицах';


--
-- TOC entry 5523 (class 0 OID 0)
-- Dependencies: 235
-- Name: COLUMN persons.last_name; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.persons.last_name IS 'Фамилия';


--
-- TOC entry 5524 (class 0 OID 0)
-- Dependencies: 235
-- Name: COLUMN persons.first_name; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.persons.first_name IS 'Имя';


--
-- TOC entry 5525 (class 0 OID 0)
-- Dependencies: 235
-- Name: COLUMN persons.middle_name; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.persons.middle_name IS 'Отчество';


--
-- TOC entry 234 (class 1259 OID 19208)
-- Name: persons_person_id_seq; Type: SEQUENCE; Schema: app; Owner: app_owner
--

ALTER TABLE app.persons ALTER COLUMN person_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME app.persons_person_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 238 (class 1259 OID 19259)
-- Name: teachers; Type: TABLE; Schema: app; Owner: app_owner
--

CREATE TABLE app.teachers (
    teacher_id bigint NOT NULL,
    employee_number character varying(30) NOT NULL,
    department_id bigint NOT NULL,
    "position" character varying(100) NOT NULL,
    hire_date date NOT NULL,
    status character varying(30) NOT NULL,
    segment_id bigint NOT NULL,
    CONSTRAINT chk_teachers_status CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'on_leave'::character varying, 'dismissed'::character varying])::text[])))
);

ALTER TABLE ONLY app.teachers FORCE ROW LEVEL SECURITY;


ALTER TABLE app.teachers OWNER TO app_owner;

--
-- TOC entry 5528 (class 0 OID 0)
-- Dependencies: 238
-- Name: TABLE teachers; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON TABLE app.teachers IS 'Сведения о преподавателях образовательного учреждения';


--
-- TOC entry 5529 (class 0 OID 0)
-- Dependencies: 238
-- Name: COLUMN teachers.employee_number; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.teachers.employee_number IS 'Уникальный табельный номер преподавателя';


--
-- TOC entry 5530 (class 0 OID 0)
-- Dependencies: 238
-- Name: COLUMN teachers."position"; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.teachers."position" IS 'Должность преподавателя';


--
-- TOC entry 5531 (class 0 OID 0)
-- Dependencies: 238
-- Name: COLUMN teachers.hire_date; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.teachers.hire_date IS 'Дата приема на работу';


--
-- TOC entry 5532 (class 0 OID 0)
-- Dependencies: 238
-- Name: COLUMN teachers.status; Type: COMMENT; Schema: app; Owner: app_owner
--

COMMENT ON COLUMN app.teachers.status IS 'Статус преподавателя';


--
-- TOC entry 248 (class 1259 OID 19385)
-- Name: change_log; Type: TABLE; Schema: audit; Owner: postgres
--

CREATE TABLE audit.change_log (
    change_id bigint NOT NULL,
    changed_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    username text NOT NULL,
    table_schema text NOT NULL,
    table_name text NOT NULL,
    operation character varying(10) NOT NULL,
    row_id text,
    old_data jsonb,
    new_data jsonb,
    CONSTRAINT chk_change_log_operation CHECK (((operation)::text = ANY ((ARRAY['INSERT'::character varying, 'UPDATE'::character varying, 'DELETE'::character varying])::text[])))
);


ALTER TABLE audit.change_log OWNER TO postgres;

--
-- TOC entry 5534 (class 0 OID 0)
-- Dependencies: 248
-- Name: TABLE change_log; Type: COMMENT; Schema: audit; Owner: postgres
--

COMMENT ON TABLE audit.change_log IS 'Журнал изменений данных в таблицах приложения';


--
-- TOC entry 5535 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN change_log.operation; Type: COMMENT; Schema: audit; Owner: postgres
--

COMMENT ON COLUMN audit.change_log.operation IS 'Тип операции';


--
-- TOC entry 5536 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN change_log.old_data; Type: COMMENT; Schema: audit; Owner: postgres
--

COMMENT ON COLUMN audit.change_log.old_data IS 'Состояние строки до изменения';


--
-- TOC entry 5537 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN change_log.new_data; Type: COMMENT; Schema: audit; Owner: postgres
--

COMMENT ON COLUMN audit.change_log.new_data IS 'Состояние строки после изменения';


--
-- TOC entry 247 (class 1259 OID 19384)
-- Name: change_log_change_id_seq; Type: SEQUENCE; Schema: audit; Owner: postgres
--

ALTER TABLE audit.change_log ALTER COLUMN change_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME audit.change_log_change_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 254 (class 1259 OID 19489)
-- Name: function_calls; Type: TABLE; Schema: audit; Owner: postgres
--

CREATE TABLE audit.function_calls (
    call_id bigint NOT NULL,
    call_time timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    function_name text NOT NULL,
    caller_role text NOT NULL,
    input_params jsonb DEFAULT '{}'::jsonb NOT NULL,
    success boolean NOT NULL,
    error_message text
);


ALTER TABLE audit.function_calls OWNER TO postgres;

--
-- TOC entry 253 (class 1259 OID 19488)
-- Name: function_calls_call_id_seq; Type: SEQUENCE; Schema: audit; Owner: postgres
--

ALTER TABLE audit.function_calls ALTER COLUMN call_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME audit.function_calls_call_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 246 (class 1259 OID 19373)
-- Name: login_log; Type: TABLE; Schema: audit; Owner: postgres
--

CREATE TABLE audit.login_log (
    login_id bigint NOT NULL,
    login_time timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    username text NOT NULL,
    client_ip inet
);


ALTER TABLE audit.login_log OWNER TO postgres;

--
-- TOC entry 5540 (class 0 OID 0)
-- Dependencies: 246
-- Name: TABLE login_log; Type: COMMENT; Schema: audit; Owner: postgres
--

COMMENT ON TABLE audit.login_log IS 'Журнал подключений пользователей к базе данных';


--
-- TOC entry 5541 (class 0 OID 0)
-- Dependencies: 246
-- Name: COLUMN login_log.login_time; Type: COMMENT; Schema: audit; Owner: postgres
--

COMMENT ON COLUMN audit.login_log.login_time IS 'Дата и время подключения пользователя';


--
-- TOC entry 5542 (class 0 OID 0)
-- Dependencies: 246
-- Name: COLUMN login_log.username; Type: COMMENT; Schema: audit; Owner: postgres
--

COMMENT ON COLUMN audit.login_log.username IS 'Имя роли, выполнившей подключение';


--
-- TOC entry 5543 (class 0 OID 0)
-- Dependencies: 246
-- Name: COLUMN login_log.client_ip; Type: COMMENT; Schema: audit; Owner: postgres
--

COMMENT ON COLUMN audit.login_log.client_ip IS 'IP-адрес клиента';


--
-- TOC entry 245 (class 1259 OID 19372)
-- Name: login_log_login_id_seq; Type: SEQUENCE; Schema: audit; Owner: postgres
--

ALTER TABLE audit.login_log ALTER COLUMN login_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME audit.login_log_login_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 267 (class 1259 OID 19732)
-- Name: row_change_log; Type: TABLE; Schema: audit; Owner: postgres
--

CREATE TABLE audit.row_change_log (
    change_id bigint NOT NULL,
    changed_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    username text NOT NULL,
    table_schema text NOT NULL,
    table_name text NOT NULL,
    operation text NOT NULL,
    row_id text NOT NULL,
    old_data jsonb NOT NULL,
    new_data jsonb,
    CONSTRAINT row_change_log_operation_check CHECK ((operation = ANY (ARRAY['UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE audit.row_change_log OWNER TO postgres;

--
-- TOC entry 268 (class 1259 OID 19753)
-- Name: row_change_log_archive; Type: TABLE; Schema: audit; Owner: postgres
--

CREATE TABLE audit.row_change_log_archive (
    change_id bigint NOT NULL,
    changed_at timestamp with time zone NOT NULL,
    username text NOT NULL,
    table_schema text NOT NULL,
    table_name text NOT NULL,
    operation text NOT NULL,
    row_id text NOT NULL,
    old_data jsonb NOT NULL,
    new_data jsonb,
    archived_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    CONSTRAINT row_change_log_archive_operation_check CHECK ((operation = ANY (ARRAY['UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE audit.row_change_log_archive OWNER TO postgres;

--
-- TOC entry 266 (class 1259 OID 19731)
-- Name: row_change_log_change_id_seq; Type: SEQUENCE; Schema: audit; Owner: postgres
--

ALTER TABLE audit.row_change_log ALTER COLUMN change_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME audit.row_change_log_change_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 270 (class 1259 OID 19774)
-- Name: temp_access_log; Type: TABLE; Schema: audit; Owner: postgres
--

CREATE TABLE audit.temp_access_log (
    request_id bigint NOT NULL,
    request_time timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    caller_role name NOT NULL,
    operation text NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    caller_login name NOT NULL,
    backend_pid integer NOT NULL,
    backend_start timestamp with time zone NOT NULL,
    CONSTRAINT chk_temp_access_expiration CHECK ((expires_at > request_time))
);


ALTER TABLE audit.temp_access_log OWNER TO postgres;

--
-- TOC entry 269 (class 1259 OID 19773)
-- Name: temp_access_log_request_id_seq; Type: SEQUENCE; Schema: audit; Owner: postgres
--

ALTER TABLE audit.temp_access_log ALTER COLUMN request_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME audit.temp_access_log_request_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 229 (class 1259 OID 19153)
-- Name: academic_groups; Type: TABLE; Schema: ref; Owner: app_owner
--

CREATE TABLE ref.academic_groups (
    group_id bigint NOT NULL,
    group_code character varying(30) NOT NULL,
    program_id bigint NOT NULL,
    admission_year integer NOT NULL,
    CONSTRAINT chk_academic_groups_admission_year CHECK (((admission_year >= 2000) AND (admission_year <= 2100)))
);


ALTER TABLE ref.academic_groups OWNER TO app_owner;

--
-- TOC entry 5548 (class 0 OID 0)
-- Dependencies: 229
-- Name: TABLE academic_groups; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON TABLE ref.academic_groups IS 'Справочник учебных групп';


--
-- TOC entry 5549 (class 0 OID 0)
-- Dependencies: 229
-- Name: COLUMN academic_groups.group_code; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON COLUMN ref.academic_groups.group_code IS 'Уникальный код учебной группы';


--
-- TOC entry 5550 (class 0 OID 0)
-- Dependencies: 229
-- Name: COLUMN academic_groups.admission_year; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON COLUMN ref.academic_groups.admission_year IS 'Год поступления учебной группы';


--
-- TOC entry 228 (class 1259 OID 19152)
-- Name: academic_groups_group_id_seq; Type: SEQUENCE; Schema: ref; Owner: app_owner
--

ALTER TABLE ref.academic_groups ALTER COLUMN group_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME ref.academic_groups_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 19120)
-- Name: departments; Type: TABLE; Schema: ref; Owner: app_owner
--

CREATE TABLE ref.departments (
    department_id bigint NOT NULL,
    department_code character varying(20) NOT NULL,
    department_name character varying(150) NOT NULL
);


ALTER TABLE ref.departments OWNER TO app_owner;

--
-- TOC entry 5552 (class 0 OID 0)
-- Dependencies: 225
-- Name: TABLE departments; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON TABLE ref.departments IS 'Справочник кафедр образовательного учреждения';


--
-- TOC entry 224 (class 1259 OID 19119)
-- Name: departments_department_id_seq; Type: SEQUENCE; Schema: ref; Owner: app_owner
--

ALTER TABLE ref.departments ALTER COLUMN department_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME ref.departments_department_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 231 (class 1259 OID 19172)
-- Name: disciplines; Type: TABLE; Schema: ref; Owner: app_owner
--

CREATE TABLE ref.disciplines (
    discipline_id bigint NOT NULL,
    discipline_code character varying(30) NOT NULL,
    discipline_name character varying(200) NOT NULL,
    department_id bigint NOT NULL,
    total_hours integer NOT NULL,
    credits numeric(4,1) NOT NULL,
    CONSTRAINT chk_disciplines_credits CHECK ((credits > (0)::numeric)),
    CONSTRAINT chk_disciplines_total_hours CHECK ((total_hours > 0))
);


ALTER TABLE ref.disciplines OWNER TO app_owner;

--
-- TOC entry 5554 (class 0 OID 0)
-- Dependencies: 231
-- Name: TABLE disciplines; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON TABLE ref.disciplines IS 'Справочник учебных дисциплин';


--
-- TOC entry 5555 (class 0 OID 0)
-- Dependencies: 231
-- Name: COLUMN disciplines.total_hours; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON COLUMN ref.disciplines.total_hours IS 'Общая трудоемкость дисциплины в часах';


--
-- TOC entry 5556 (class 0 OID 0)
-- Dependencies: 231
-- Name: COLUMN disciplines.credits; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON COLUMN ref.disciplines.credits IS 'Количество зачетных единиц дисциплины';


--
-- TOC entry 230 (class 1259 OID 19171)
-- Name: disciplines_discipline_id_seq; Type: SEQUENCE; Schema: ref; Owner: app_owner
--

ALTER TABLE ref.disciplines ALTER COLUMN discipline_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME ref.disciplines_discipline_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 227 (class 1259 OID 19133)
-- Name: education_programs; Type: TABLE; Schema: ref; Owner: app_owner
--

CREATE TABLE ref.education_programs (
    program_id bigint NOT NULL,
    program_code character varying(30) NOT NULL,
    program_name character varying(200) NOT NULL,
    department_id bigint NOT NULL,
    education_level character varying(20) NOT NULL,
    CONSTRAINT chk_education_programs_level CHECK (((education_level)::text = ANY ((ARRAY['bachelor'::character varying, 'specialist'::character varying, 'master'::character varying])::text[])))
);


ALTER TABLE ref.education_programs OWNER TO app_owner;

--
-- TOC entry 5558 (class 0 OID 0)
-- Dependencies: 227
-- Name: TABLE education_programs; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON TABLE ref.education_programs IS 'Справочник образовательных программ';


--
-- TOC entry 5559 (class 0 OID 0)
-- Dependencies: 227
-- Name: COLUMN education_programs.education_level; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON COLUMN ref.education_programs.education_level IS 'Уровень образования: bachelor, specialist или master';


--
-- TOC entry 226 (class 1259 OID 19132)
-- Name: education_programs_program_id_seq; Type: SEQUENCE; Schema: ref; Owner: app_owner
--

ALTER TABLE ref.education_programs ALTER COLUMN program_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME ref.education_programs_program_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 260 (class 1259 OID 19539)
-- Name: segment; Type: TABLE; Schema: ref; Owner: app_owner
--

CREATE TABLE ref.segment (
    segment_id bigint NOT NULL,
    segment_code character varying(30) NOT NULL,
    segment_name character varying(150) NOT NULL,
    department_id bigint NOT NULL
);


ALTER TABLE ref.segment OWNER TO app_owner;

--
-- TOC entry 263 (class 1259 OID 19663)
-- Name: segment_access; Type: TABLE; Schema: ref; Owner: app_owner
--

CREATE TABLE ref.segment_access (
    actor_id bigint NOT NULL,
    segment_id bigint NOT NULL
);


ALTER TABLE ref.segment_access OWNER TO app_owner;

--
-- TOC entry 262 (class 1259 OID 19647)
-- Name: segment_actors; Type: TABLE; Schema: ref; Owner: app_owner
--

CREATE TABLE ref.segment_actors (
    actor_id bigint NOT NULL,
    login_role name NOT NULL,
    person_id bigint
);


ALTER TABLE ref.segment_actors OWNER TO app_owner;

--
-- TOC entry 261 (class 1259 OID 19646)
-- Name: segment_actors_actor_id_seq; Type: SEQUENCE; Schema: ref; Owner: app_owner
--

ALTER TABLE ref.segment_actors ALTER COLUMN actor_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME ref.segment_actors_actor_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 259 (class 1259 OID 19538)
-- Name: segment_segment_id_seq; Type: SEQUENCE; Schema: ref; Owner: app_owner
--

ALTER TABLE ref.segment ALTER COLUMN segment_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME ref.segment_segment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 233 (class 1259 OID 19194)
-- Name: semesters; Type: TABLE; Schema: ref; Owner: app_owner
--

CREATE TABLE ref.semesters (
    semester_id bigint NOT NULL,
    academic_year character varying(9) NOT NULL,
    semester_number integer NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    CONSTRAINT chk_semesters_dates CHECK ((end_date > start_date)),
    CONSTRAINT chk_semesters_number CHECK ((semester_number = ANY (ARRAY[1, 2])))
);


ALTER TABLE ref.semesters OWNER TO app_owner;

--
-- TOC entry 5561 (class 0 OID 0)
-- Dependencies: 233
-- Name: TABLE semesters; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON TABLE ref.semesters IS 'Справочник учебных семестров';


--
-- TOC entry 5562 (class 0 OID 0)
-- Dependencies: 233
-- Name: COLUMN semesters.academic_year; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON COLUMN ref.semesters.academic_year IS 'Учебный год';


--
-- TOC entry 5563 (class 0 OID 0)
-- Dependencies: 233
-- Name: COLUMN semesters.semester_number; Type: COMMENT; Schema: ref; Owner: app_owner
--

COMMENT ON COLUMN ref.semesters.semester_number IS 'Номер семестра (1/2)';


--
-- TOC entry 232 (class 1259 OID 19193)
-- Name: semesters_semester_id_seq; Type: SEQUENCE; Schema: ref; Owner: app_owner
--

ALTER TABLE ref.semesters ALTER COLUMN semester_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME ref.semesters_semester_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 252 (class 1259 OID 19479)
-- Name: ddl_test; Type: TABLE; Schema: stg; Owner: app_owner
--

CREATE TABLE stg.ddl_test (
    test_id bigint NOT NULL,
    note text
);


ALTER TABLE stg.ddl_test OWNER TO app_owner;

--
-- TOC entry 251 (class 1259 OID 19478)
-- Name: ddl_test_test_id_seq; Type: SEQUENCE; Schema: stg; Owner: app_owner
--

ALTER TABLE stg.ddl_test ALTER COLUMN test_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME stg.ddl_test_test_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 256 (class 1259 OID 19510)
-- Name: semester_check_test; Type: TABLE; Schema: stg; Owner: postgres
--

CREATE TABLE stg.semester_check_test (
    test_id bigint NOT NULL,
    semester_number integer NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    CONSTRAINT chk_semester_rules CHECK (((semester_number = ANY (ARRAY[1, 2])) AND (end_date > start_date) AND ((end_date - start_date) <= 200)))
);


ALTER TABLE stg.semester_check_test OWNER TO postgres;

--
-- TOC entry 255 (class 1259 OID 19509)
-- Name: semester_check_test_test_id_seq; Type: SEQUENCE; Schema: stg; Owner: postgres
--

ALTER TABLE stg.semester_check_test ALTER COLUMN test_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME stg.semester_check_test_test_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 258 (class 1259 OID 19521)
-- Name: semester_trigger_test; Type: TABLE; Schema: stg; Owner: postgres
--

CREATE TABLE stg.semester_trigger_test (
    test_id bigint NOT NULL,
    semester_number integer NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL
);


ALTER TABLE stg.semester_trigger_test OWNER TO postgres;

--
-- TOC entry 257 (class 1259 OID 19520)
-- Name: semester_trigger_test_test_id_seq; Type: SEQUENCE; Schema: stg; Owner: postgres
--

ALTER TABLE stg.semester_trigger_test ALTER COLUMN test_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME stg.semester_trigger_test_test_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 250 (class 1259 OID 19407)
-- Name: student_import; Type: TABLE; Schema: stg; Owner: app_owner
--

CREATE TABLE stg.student_import (
    staging_id bigint NOT NULL,
    student_number character varying(30) NOT NULL,
    full_name character varying(300) NOT NULL,
    group_code character varying(30) NOT NULL,
    admission_date date NOT NULL,
    source_file character varying(255),
    loaded_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    processing_status character varying(20) DEFAULT 'pending'::character varying NOT NULL,
    CONSTRAINT chk_student_import_status CHECK (((processing_status)::text = ANY ((ARRAY['pending'::character varying, 'processed'::character varying, 'error'::character varying])::text[])))
);


ALTER TABLE stg.student_import OWNER TO app_owner;

--
-- TOC entry 5565 (class 0 OID 0)
-- Dependencies: 250
-- Name: TABLE student_import; Type: COMMENT; Schema: stg; Owner: app_owner
--

COMMENT ON TABLE stg.student_import IS 'Промежуточная таблица';


--
-- TOC entry 5566 (class 0 OID 0)
-- Dependencies: 250
-- Name: COLUMN student_import.source_file; Type: COMMENT; Schema: stg; Owner: app_owner
--

COMMENT ON COLUMN stg.student_import.source_file IS 'Имя исходного файла, из которого была загружена запись';


--
-- TOC entry 5567 (class 0 OID 0)
-- Dependencies: 250
-- Name: COLUMN student_import.processing_status; Type: COMMENT; Schema: stg; Owner: app_owner
--

COMMENT ON COLUMN stg.student_import.processing_status IS 'Состояние обработки записи';


--
-- TOC entry 249 (class 1259 OID 19406)
-- Name: student_import_staging_id_seq; Type: SEQUENCE; Schema: stg; Owner: app_owner
--

ALTER TABLE stg.student_import ALTER COLUMN staging_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME stg.student_import_staging_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 5432 (class 0 OID 19285)
-- Dependencies: 240
-- Data for Name: course_offerings; Type: TABLE DATA; Schema: app; Owner: app_owner
--

COPY app.course_offerings (course_offering_id, discipline_id, teacher_id, group_id, semester_id, control_type, segment_id) FROM stdin;
1	1	11	1	3	exam	1
2	2	12	1	3	exam	1
3	3	11	1	3	credit	1
4	1	11	2	3	exam	1
5	2	12	2	3	exam	1
6	1	11	3	3	credit	1
7	5	13	5	3	exam	2
8	4	13	5	3	exam	2
9	6	13	5	3	credit	2
10	5	13	6	3	exam	2
11	4	13	6	3	exam	2
12	7	14	7	2	exam	3
13	8	14	7	2	exam	3
14	8	14	8	2	credit	3
15	9	15	9	3	exam	4
16	10	15	9	3	exam	4
17	11	15	9	3	credit	4
19	1	11	1	1	exam	1
\.


--
-- TOC entry 5434 (class 0 OID 19324)
-- Dependencies: 242
-- Data for Name: enrollments; Type: TABLE DATA; Schema: app; Owner: app_owner
--

COPY app.enrollments (enrollment_id, course_offering_id, student_id, enrolled_at, status, segment_id) FROM stdin;
1	1	1	2026-08-25 10:00:00	active	1
2	2	1	2026-08-25 10:05:00	active	1
3	3	1	2026-08-25 10:10:00	active	1
4	1	2	2026-08-25 10:15:00	active	1
5	2	2	2026-08-25 10:20:00	active	1
6	3	2	2026-08-25 10:25:00	active	1
7	4	3	2026-08-26 09:00:00	active	1
8	5	3	2026-08-26 09:05:00	active	1
9	6	5	2026-08-27 11:00:00	active	1
10	7	7	2026-08-25 12:00:00	active	2
11	8	7	2026-08-25 12:05:00	active	2
12	9	7	2026-08-25 12:10:00	active	2
13	10	6	2026-08-27 12:00:00	active	2
14	11	6	2026-08-27 12:05:00	active	2
15	12	8	2026-02-02 09:00:00	completed	3
16	13	8	2026-02-02 09:05:00	completed	3
17	14	9	2026-02-03 10:00:00	completed	3
18	15	10	2026-08-26 13:00:00	active	4
19	16	10	2026-08-26 13:05:00	active	4
20	17	10	2026-08-26 13:10:00	active	4
22	19	1	2026-10-07 12:38:56.293061	active	1
\.


--
-- TOC entry 5436 (class 0 OID 19351)
-- Dependencies: 244
-- Data for Name: grades; Type: TABLE DATA; Schema: app; Owner: app_owner
--

COPY app.grades (grade_id, enrollment_id, grade_value, grade_type, graded_at, comment, segment_id) FROM stdin;
11	12	4	current	2026-09-16 14:30:00	Схема работает корректно	2
7	1	5	current	2026-09-08 12:30:00	Лабораторная работа выполнена без замечаний	1
6	1	4	current	2026-09-15 12:25:00	Есть небольшие замечания по оформлению	1
5	2	4	current	2026-09-10 14:10:00	Практическое задание выполнено	1
4	3	5	current	2026-09-17 10:40:00	Хороший ответ на семинаре	1
3	4	5	current	2026-09-08 12:35:00	Работа выполнена полностью	1
2	5	5	current	2026-09-10 14:15:00	Задание выполнено без ошибок	1
1	6	4	current	2026-09-17 10:45:00	Ответ в целом правильный. Проверено преподавателем.	1
9	7	4	current	2026-09-09 11:20:00	Есть замечания по SQL-запросам	1
8	8	3	current	2026-09-11 15:00:00	Необходимо доработать практическую часть	1
10	9	5	current	2026-09-14 13:10:00	Лабораторная работа защищена	1
13	10	4	current	2026-09-07 09:30:00	Запросы составлены правильно	2
12	11	5	current	2026-09-12 11:00:00	Практическая работа выполнена полностью	2
15	13	5	current	2026-09-08 10:00:00	Отличное выполнение задания	2
14	14	4	current	2026-09-13 12:15:00	Работа принята	2
19	15	5	exam	2026-06-18 10:30:00	Экзамен сдан на отлично	3
18	15	5	final	2026-06-18 11:00:00	Итоговая оценка за дисциплину	3
17	16	4	exam	2026-06-22 09:30:00	Экзамен сдан хорошо	3
16	16	4	final	2026-06-22 10:00:00	Итоговая оценка за дисциплину	3
20	17	5	final	2026-06-20 12:00:00	Дисциплина освоена на отлично	3
23	18	4	current	2026-09-09 15:20:00	Практическая работа принята	4
22	19	3	current	2026-09-14 16:00:00	Есть ошибки в расчётах	4
21	20	5	current	2026-09-18 09:45:00	Измерения выполнены корректно	4
\.


--
-- TOC entry 5428 (class 0 OID 19217)
-- Dependencies: 236
-- Data for Name: personal_files; Type: TABLE DATA; Schema: app; Owner: app_owner
--

COPY app.personal_files (person_id, birth_date, phone, email, address, passport_series, passport_number, passport_hash, segment_id) FROM stdin;
1	2005-03-14	+7-000-000-00-01	a.sokolov@example.org	г. Москва, ул. Учебная, д. 10	\\xc30d040703024c28919d3b913e957fd23501b1a165986d957f4ae8cdba6ffc02ab4e26f21bf9b4b1db62a29ac0b62f345cd8b095b10032fd9564fa100dba9a0da380c5b78af5	\\xc30d04070302f130ffb1bc13409967d237017e0b9904cf4d5f6176a32f7697bf03314b1f77538c1852b99cdf50b739ce4d8b78b95ad7b8f80899a52d7029e4ed0879f22a476913c4	\\x8a3aae4c2d8c4885a54ddcfaa2fc81065d2ab366137505528933283420fc4cd5	1
2	2005-07-22	+7-000-000-00-02	m.kuznetsova@example.org	г. Москва, ул. Академическая, д. 12	\\xc30d0407030207721de8e71f394573d235010a629855ea5ba0e4f51d432e3657edd85e26c57e57ee41c187b7884ce14036ee27583d98c5d40db52f91ffd6f9a29c7499abb1df	\\xc30d040703022041e7b79f2459e86fd23701081ed7f6b4ea0ea741c3fd0e582af401d1c1362f7c32abf3ff68c8017f45737131de8294dbc484a7355188428acd6bef153480bb3ee3	\\xb8a3d8852cc95fa78f08f18d9522288a1a7f6c245441a0ab11b37cda0ee63fa0	1
3	2004-11-08	+7-000-000-00-03	d.orlov@example.org	г. Москва, пр-т Студенческий, д. 8	\\xc30d04070302bbf8a4a2519d72f17cd235011a4b321e10942f1b450af4c553bb6b1315b32232146725b8bc5e4daa1b4bdf371a711aa1f89f97e02c70676ab147ff59d13db1db	\\xc30d04070302f2e2752945ba80de74d237012a4bc0340560a20995aee72475e77be4c379f23bfd6b274f2bbd3a7714bda3c8539daa78064b71c0c5b4530b3740fc68d09aa00fb34f	\\x80735d9f556a9c1a68ee61eb2d60d64218f11902a4d37492418ee8ebb90481f1	1
4	2005-01-19	+7-000-000-00-04	a.volkova@example.org	г. Москва, ул. Молодёжная, д. 15	\\xc30d04070302fec2aa852a00878d79d235017403231b1ad33b3b4990dadef7eac266ff05acc40749a41d82b5b78bb02b4980570a425b2eefc13a76abb4ee5930e134fad63c38	\\xc30d0407030255a001b5e9ce07b774d23701e2040d701811cda666789c8d332dde4516364656f03c48550769c4c2bc91a746d12407d7540854b416eedeea9fc7a67538e48135b53e	\\x455330615e51e174847d17a8868ff30f95913687e71b0a32c6aad15b7302328e	1
5	2004-09-30	+7-000-000-00-05	i.morozov@example.org	г. Москва, ул. Университетская, д. 21	\\xc30d0407030232de43f427e4b9ff60d235014a662d9d7ab320c8ff9c92db9704927ae66f4b38fd11c195338642c26700415268ab00dfdf004afbe992141a545d0734886dbd76	\\xc30d0407030252ba14dc9b990a7d77d23701971e1ceab891a78f35721ff0fc83c90d6f485b9d7cb49882d6af9ce06974dd31576abe822648c560a6874256c3d6a8367fe4606148f3	\\x9c5f62fa27521be7e8d6226d17e7162530f5ef70e0ee94864edb897b6c66dd77	1
6	2005-05-11	+7-000-000-00-06	e.pavlova@example.org	г. Москва, ул. Студенческая, д. 18	\\xc30d04070302fe6a727205f955926dd23501ff47e2c5720fdc897405136b6fd4bfd52bdf4bc2539eed197ae30f25ced5fa8d0be1af2f826cb112c80d98dc6b1ea2e24905c2e8	\\xc30d040703021683b3e8bd96532372d237015daebd5ec7e591eea3822403edb2aa0e24257078d69bef2c7b6683a69a16180e5ec33854795349368d31291526d678b25c4888483569	\\xa378831b8d51b9767ebcacf6413488392213fb41705fc6dba30812a73690737e	2
7	2004-12-03	+7-000-000-00-07	m.lebedev@example.org	г. Москва, ул. Научная, д. 4	\\xc30d04070302cfd327786ae3efea7fd235018f7796c2ee222fec5e067f592d530b56aae05e20a5c71e758e4aedafe140a5aed9eb70130b94baa141287caae0b62a10f4e236b6	\\xc30d04070302b9ad348f6f35b03a79d237011082a2990793a61b9db542e58b7696256ae0ff75b2f7735457fae25497c75005de2a7c7e26dd072d53a36b5f69dc325c487e13929c79	\\x961ad12d207b005cc74d99c61682135d8b7787796113524d22d8b3de072bddc0	2
8	2005-08-17	+7-000-000-00-08	d.novikova@example.org	г. Москва, ул. Инженерная, д. 9	\\xc30d04070302ad4ef594d356af7e7ed23501476bb300658f524ae428b5a1c9c0c09777fa9f4ff1e90754bbd69433a2123e9652379c37e2bf5f40fb26c9592c92fae3b40a3b07	\\xc30d04070302d91160131a9ecd456bd23701b97738561e651f576ea02af5dc45d19a7eadcfc2c81ff18c63997a2f0ba55a72b64f54b3978a5c581e6f92e08fff0dde89157ccc1f66	\\xd2f271616e385fe8d216c6f597e9a87d91851f83a9b611846d261df89661c6d8	3
9	2004-10-26	+7-000-000-00-09	k.fedorov@example.org	г. Москва, ул. Техническая, д. 14	\\xc30d04070302c95010d2c06e30f66ad2350129baa2250812bd5304e88045d1f199284df26c33f4087e1e28aa9be4132fa38e5f5147edbdb228bbf22440c0f70b9d4e1bf7e2be	\\xc30d04070302fc2e4fe67667719979d23701308ab5eed9c38f5b3250d9bde336a89b579df447073ca6f5369bcd6a98e70855bae26e91aba8d33f80d3ebea99d3ad28be0df31398c8	\\x83b6ddc0499b687249a659ff150808db441dc868297d9063cd7690353fe3b1df	3
10	2005-02-06	+7-000-000-00-10	p.smirnova@example.org	г. Москва, ул. Лабораторная, д. 6	\\xc30d0407030267210d7620eb35ad75d235014767fc4a7aeeb07aa484b87e165e3758c324c0b3237622c2eed9d3ee0f0135a7a6df28a4ba315966b17409527b36582fa4e0a169	\\xc30d0407030292ebc7f5cc80107f7ed237017328cb8bc583730592e6ba559ffc9fda3afa13736af3229cd46f3387cdcf1037cd333b79037464ea5f7aa7bcc5d6d1f204a0bed7d85b	\\x6a5e847083e9516b42137f8f57f4fc8356e4c030d2160e195f23cca05a90c470	4
11	1981-04-12	+7-000-000-01-01	a.zakharov@example.org	г. Москва, ул. Профессорская, д. 7	\\xc30d04070302cfb5720d5c5db1a268d23501700019d86fcd3f848004c6588dab568ac4896d9db8f4bf32ade62da3366f89d1cdfb5e8db376db3320b493e859be2cd77a7ecb6d	\\xc30d040703024039f74cb8b8d7316fd23701588bcdcb13274d16684a02ec86647c5264a616a6f34c823a96894543e8a27e5895339b6fd57814e0313d7e509c1661cc7ea8f94b071f	\\xd559f15954cd63de7632e174487a5b33857133287dc772a369106aaf54b8b4ae	1
12	1987-09-24	+7-000-000-01-02	n.melnikova@example.org	г. Москва, ул. Академика, д. 16	\\xc30d0407030252e86b323de7cf6e76d23501ea1f001dc608798fdee9e3e5b209fd68db4715e5adb352b2ef104e49a7df77d4b80b05f2e7e0c921c06ee3959eabc1f195e4b043	\\xc30d040703024ccad9d2d58f22a775d23701f669cabf57cd529700cd7ff3afcfac6baf264860b5e232a747d37151bd2d176530acd90c40129798045a97ae80e10e35ff1200e0a47e	\\x8ddacec3f6dff895e6e377e74281c2c2073201b6dd7ee502c447cd272198c5c4	1
13	1978-06-15	+7-000-000-01-03	o.belov@example.org	г. Москва, ул. Научных Работников, д. 3	\\xc30d04070302234230d718e3bbd567d23501c05c0a70f8b32b0791ed24040f11bb0ecf291bb3e18930c1528fdb9fadf2b74abf0b88056a2e594fc752ff6384e39d6ffcec26ba	\\xc30d04070302f9d63f0225b460196bd237018b764c71d38d9dfdb722569620efedb0222e733f2109af08705084460d5caa38baf23ba84a1de644918a064a7314414a4ed0699ea4b4	\\x76b712c62ca16bcb469bfaef02ac55b9c7ce03d8f3229ba07ca0010e56ce6c55	2
14	1990-02-28	+7-000-000-01-04	i.gromova@example.org	г. Москва, ул. Университетская, д. 32	\\xc30d04070302dc52440e3b9ce69a71d23501d39e93465b02a64606016c0c35bf9931a2de1b281026286775f09a1ed62802020040fe9d1917d07c3d094299124a845361c83e82	\\xc30d04070302eea5a91e6f0826677cd237014e13d0ee1168583caa53e8d6611eb4ba9616a94d58a6fb32bc4164926f66a4ae0b3ffc6e59ac18f35e60959c72e169da2e1c93369fc5	\\xf27c11b109dcfbcf2b9f99d63e3f69f0e6d779881e26a8d69a3548414b9babcb	3
15	1984-12-07	+7-000-000-01-05	m.krylov@example.org	г. Москва, пр-т Науки, д. 25	\\xc30d0407030258b25a9a777eeca86ed235013d2202dbaad26c74a61e7cbc664318aaa055e186fb04ff130762c634b81f954b5c8e702f386e452a52f568097a2e0cb6d80a8576	\\xc30d0407030241b062a866fa4b0d6ed2370182f21642b5207a9c75119052a8028b6712829e0d02ac4fc45b9ebde777941239088a03eba77eab7e4325fa41b8ac72ba3b15b947fb5d	\\x93e2178af42f9183c5a534e793d0db01f37a58bb2dfc8c4562da169b0ed0ad0b	4
\.


--
-- TOC entry 5427 (class 0 OID 19209)
-- Dependencies: 235
-- Data for Name: persons; Type: TABLE DATA; Schema: app; Owner: app_owner
--

COPY app.persons (person_id, last_name, first_name, middle_name, segment_id) FROM stdin;
1	Соколов	Александр	Игоревич	1
2	Кузнецова	Мария	Андреевна	1
3	Орлов	Дмитрий	Сергеевич	1
4	Волкова	Анна	Михайловна	1
5	Морозов	Илья	Алексеевич	1
6	Павлова	Екатерина	Романовна	2
7	Лебедев	Максим	Олегович	2
8	Новикова	Дарья	Викторовна	3
9	Фёдоров	Кирилл	Денисович	3
10	Смирнова	Полина	Евгеньевна	4
11	Захаров	Андрей	Владимирович	1
12	Мельникова	Наталья	Сергеевна	1
13	Белов	Олег	Петрович	2
14	Громова	Ирина	Александровна	3
15	Крылов	Михаил	Викторович	4
\.


--
-- TOC entry 5429 (class 0 OID 19235)
-- Dependencies: 237
-- Data for Name: students; Type: TABLE DATA; Schema: app; Owner: app_owner
--

COPY app.students (student_id, student_number, group_id, admission_date, status, segment_id) FROM stdin;
1	ST-2023-001	1	2023-09-01	active	1
2	ST-2023-002	1	2023-09-01	active	1
3	ST-2023-003	2	2023-09-01	active	1
4	ST-2023-004	2	2023-09-01	academic_leave	1
5	ST-2024-001	3	2024-09-02	active	1
6	ST-2024-002	6	2024-09-02	active	2
7	ST-2023-005	5	2023-09-01	active	2
8	ST-2023-006	7	2023-09-01	active	3
9	ST-2024-003	8	2024-09-02	active	3
10	ST-2023-007	9	2023-09-01	active	4
\.


--
-- TOC entry 5430 (class 0 OID 19259)
-- Dependencies: 238
-- Data for Name: teachers; Type: TABLE DATA; Schema: app; Owner: app_owner
--

COPY app.teachers (teacher_id, employee_number, department_id, "position", hire_date, status, segment_id) FROM stdin;
11	EMP-001	1	Доцент	2012-09-01	active	1
12	EMP-002	1	Старший преподаватель	2016-02-15	active	1
13	EMP-003	2	Профессор	2006-09-01	active	2
14	EMP-004	3	Доцент	2018-09-01	on_leave	3
15	EMP-005	4	Доцент	2011-09-01	active	4
\.


--
-- TOC entry 5440 (class 0 OID 19385)
-- Dependencies: 248
-- Data for Name: change_log; Type: TABLE DATA; Schema: audit; Owner: postgres
--

COPY audit.change_log (change_id, changed_at, username, table_schema, table_name, operation, row_id, old_data, new_data) FROM stdin;
1	2026-09-21 00:13:28.245579+07	postgres	app	grades	UPDATE	1	{"comment": "***", "grade_id": 1, "graded_at": "2026-09-17T10:45:00", "grade_type": "current", "grade_value": 4, "enrollment_id": 6}	{"comment": "***", "grade_id": 1, "graded_at": "2026-09-17T10:45:00", "grade_type": "current", "grade_value": 4, "enrollment_id": 6}
35	2026-10-07 00:31:22.029099+07	postgres	app	grades	INSERT	25	\N	{"comment": "***", "grade_id": 25, "graded_at": "2026-10-07T00:31:22.029099", "grade_type": "current", "grade_value": 5, "enrollment_id": 1}
36	2026-10-07 00:41:37.502162+07	postgres	app	grades	DELETE	25	{"comment": "***", "grade_id": 25, "graded_at": "2026-10-07T00:31:22.029099", "grade_type": "current", "grade_value": 5, "enrollment_id": 1}	\N
37	2026-10-07 12:30:47.161898+07	postgres	app	grades	INSERT	26	\N	{"comment": "***", "grade_id": 26, "graded_at": "2026-10-07T12:30:47.161898", "grade_type": "current", "grade_value": 5, "enrollment_id": 1}
38	2026-10-07 12:31:22.02412+07	postgres	app	grades	DELETE	26	{"comment": "***", "grade_id": 26, "graded_at": "2026-10-07T12:30:47.161898", "grade_type": "current", "grade_value": 5, "enrollment_id": 1}	\N
39	2026-11-09 15:19:48.511879+07	postgres	app	students	UPDATE	1	{"status": "active", "group_id": 1, "segment_id": null, "student_id": 1, "admission_date": "2023-09-01", "student_number": "***"}	{"status": "active", "group_id": 1, "segment_id": 1, "student_id": 1, "admission_date": "2023-09-01", "student_number": "***"}
40	2026-11-09 15:19:48.511879+07	postgres	app	students	UPDATE	2	{"status": "active", "group_id": 1, "segment_id": null, "student_id": 2, "admission_date": "2023-09-01", "student_number": "***"}	{"status": "active", "group_id": 1, "segment_id": 1, "student_id": 2, "admission_date": "2023-09-01", "student_number": "***"}
41	2026-11-09 15:19:48.511879+07	postgres	app	students	UPDATE	3	{"status": "active", "group_id": 2, "segment_id": null, "student_id": 3, "admission_date": "2023-09-01", "student_number": "***"}	{"status": "active", "group_id": 2, "segment_id": 1, "student_id": 3, "admission_date": "2023-09-01", "student_number": "***"}
42	2026-11-09 15:19:48.511879+07	postgres	app	students	UPDATE	4	{"status": "academic_leave", "group_id": 2, "segment_id": null, "student_id": 4, "admission_date": "2023-09-01", "student_number": "***"}	{"status": "academic_leave", "group_id": 2, "segment_id": 1, "student_id": 4, "admission_date": "2023-09-01", "student_number": "***"}
32	2026-09-21 22:05:20.599959+07	postgres	app	grades	INSERT	24	\N	{"comment": "***", "grade_id": 24, "graded_at": "2026-09-21T22:05:20.599959", "grade_type": "current", "grade_value": 3, "enrollment_id": 1}
33	2026-09-21 22:05:29.700565+07	postgres	app	grades	UPDATE	24	{"comment": "***", "grade_id": 24, "graded_at": "2026-09-21T22:05:20.599959", "grade_type": "current", "grade_value": 3, "enrollment_id": 1}	{"comment": "***", "grade_id": 24, "graded_at": "2026-09-21T22:05:20.599959", "grade_type": "current", "grade_value": 4, "enrollment_id": 1}
34	2026-09-21 22:05:39.340379+07	postgres	app	grades	DELETE	24	{"comment": "***", "grade_id": 24, "graded_at": "2026-09-21T22:05:20.599959", "grade_type": "current", "grade_value": 4, "enrollment_id": 1}	\N
43	2026-11-09 15:19:48.511879+07	postgres	app	students	UPDATE	5	{"status": "active", "group_id": 3, "segment_id": null, "student_id": 5, "admission_date": "2024-09-02", "student_number": "***"}	{"status": "active", "group_id": 3, "segment_id": 1, "student_id": 5, "admission_date": "2024-09-02", "student_number": "***"}
44	2026-11-09 15:19:48.511879+07	postgres	app	students	UPDATE	6	{"status": "active", "group_id": 6, "segment_id": null, "student_id": 6, "admission_date": "2024-09-02", "student_number": "***"}	{"status": "active", "group_id": 6, "segment_id": 2, "student_id": 6, "admission_date": "2024-09-02", "student_number": "***"}
45	2026-11-09 15:19:48.511879+07	postgres	app	students	UPDATE	7	{"status": "active", "group_id": 5, "segment_id": null, "student_id": 7, "admission_date": "2023-09-01", "student_number": "***"}	{"status": "active", "group_id": 5, "segment_id": 2, "student_id": 7, "admission_date": "2023-09-01", "student_number": "***"}
46	2026-11-09 15:19:48.511879+07	postgres	app	students	UPDATE	8	{"status": "active", "group_id": 7, "segment_id": null, "student_id": 8, "admission_date": "2023-09-01", "student_number": "***"}	{"status": "active", "group_id": 7, "segment_id": 3, "student_id": 8, "admission_date": "2023-09-01", "student_number": "***"}
47	2026-11-09 15:19:48.511879+07	postgres	app	students	UPDATE	9	{"status": "active", "group_id": 8, "segment_id": null, "student_id": 9, "admission_date": "2024-09-02", "student_number": "***"}	{"status": "active", "group_id": 8, "segment_id": 3, "student_id": 9, "admission_date": "2024-09-02", "student_number": "***"}
48	2026-11-09 15:19:48.511879+07	postgres	app	students	UPDATE	10	{"status": "active", "group_id": 9, "segment_id": null, "student_id": 10, "admission_date": "2023-09-01", "student_number": "***"}	{"status": "active", "group_id": 9, "segment_id": 4, "student_id": 10, "admission_date": "2023-09-01", "student_number": "***"}
75	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	12	{"comment": "***", "grade_id": 12, "graded_at": "2026-09-12T11:00:00", "grade_type": "current", "segment_id": null, "grade_value": 5, "enrollment_id": 11}	{"comment": "***", "grade_id": 12, "graded_at": "2026-09-12T11:00:00", "grade_type": "current", "segment_id": 2, "grade_value": 5, "enrollment_id": 11}
76	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	11	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": null, "grade_value": 4, "enrollment_id": 12}	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}
77	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	15	{"comment": "***", "grade_id": 15, "graded_at": "2026-09-08T10:00:00", "grade_type": "current", "segment_id": null, "grade_value": 5, "enrollment_id": 13}	{"comment": "***", "grade_id": 15, "graded_at": "2026-09-08T10:00:00", "grade_type": "current", "segment_id": 2, "grade_value": 5, "enrollment_id": 13}
78	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	14	{"comment": "***", "grade_id": 14, "graded_at": "2026-09-13T12:15:00", "grade_type": "current", "segment_id": null, "grade_value": 4, "enrollment_id": 14}	{"comment": "***", "grade_id": 14, "graded_at": "2026-09-13T12:15:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 14}
64	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	7	{"comment": "***", "grade_id": 7, "graded_at": "2026-09-08T12:30:00", "grade_type": "current", "segment_id": null, "grade_value": 5, "enrollment_id": 1}	{"comment": "***", "grade_id": 7, "graded_at": "2026-09-08T12:30:00", "grade_type": "current", "segment_id": 1, "grade_value": 5, "enrollment_id": 1}
65	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	6	{"comment": "***", "grade_id": 6, "graded_at": "2026-09-15T12:25:00", "grade_type": "current", "segment_id": null, "grade_value": 4, "enrollment_id": 1}	{"comment": "***", "grade_id": 6, "graded_at": "2026-09-15T12:25:00", "grade_type": "current", "segment_id": 1, "grade_value": 4, "enrollment_id": 1}
66	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	5	{"comment": "***", "grade_id": 5, "graded_at": "2026-09-10T14:10:00", "grade_type": "current", "segment_id": null, "grade_value": 4, "enrollment_id": 2}	{"comment": "***", "grade_id": 5, "graded_at": "2026-09-10T14:10:00", "grade_type": "current", "segment_id": 1, "grade_value": 4, "enrollment_id": 2}
2	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	1	{"email": "***", "phone": "***", "address": "***", "person_id": 1, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 1, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302f130ffb1bc13409967d237017e0b9904cf4d5f6176a32f7697bf03314b1f77538c1852b99cdf50b739ce4d8b78b95ad7b8f80899a52d7029e4ed0879f22a476913c4", "passport_series_enc": "\\\\xc30d040703024c28919d3b913e957fd23501b1a165986d957f4ae8cdba6ffc02ab4e26f21bf9b4b1db62a29ac0b62f345cd8b095b10032fd9564fa100dba9a0da380c5b78af5"}
3	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	2	{"email": "***", "phone": "***", "address": "***", "person_id": 2, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 2, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703022041e7b79f2459e86fd23701081ed7f6b4ea0ea741c3fd0e582af401d1c1362f7c32abf3ff68c8017f45737131de8294dbc484a7355188428acd6bef153480bb3ee3", "passport_series_enc": "\\\\xc30d0407030207721de8e71f394573d235010a629855ea5ba0e4f51d432e3657edd85e26c57e57ee41c187b7884ce14036ee27583d98c5d40db52f91ffd6f9a29c7499abb1df"}
4	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	3	{"email": "***", "phone": "***", "address": "***", "person_id": 3, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 3, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302f2e2752945ba80de74d237012a4bc0340560a20995aee72475e77be4c379f23bfd6b274f2bbd3a7714bda3c8539daa78064b71c0c5b4530b3740fc68d09aa00fb34f", "passport_series_enc": "\\\\xc30d04070302bbf8a4a2519d72f17cd235011a4b321e10942f1b450af4c553bb6b1315b32232146725b8bc5e4daa1b4bdf371a711aa1f89f97e02c70676ab147ff59d13db1db"}
5	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	4	{"email": "***", "phone": "***", "address": "***", "person_id": 4, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 4, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030255a001b5e9ce07b774d23701e2040d701811cda666789c8d332dde4516364656f03c48550769c4c2bc91a746d12407d7540854b416eedeea9fc7a67538e48135b53e", "passport_series_enc": "\\\\xc30d04070302fec2aa852a00878d79d235017403231b1ad33b3b4990dadef7eac266ff05acc40749a41d82b5b78bb02b4980570a425b2eefc13a76abb4ee5930e134fad63c38"}
6	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	5	{"email": "***", "phone": "***", "address": "***", "person_id": 5, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 5, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030252ba14dc9b990a7d77d23701971e1ceab891a78f35721ff0fc83c90d6f485b9d7cb49882d6af9ce06974dd31576abe822648c560a6874256c3d6a8367fe4606148f3", "passport_series_enc": "\\\\xc30d0407030232de43f427e4b9ff60d235014a662d9d7ab320c8ff9c92db9704927ae66f4b38fd11c195338642c26700415268ab00dfdf004afbe992141a545d0734886dbd76"}
7	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	6	{"email": "***", "phone": "***", "address": "***", "person_id": 6, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 6, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703021683b3e8bd96532372d237015daebd5ec7e591eea3822403edb2aa0e24257078d69bef2c7b6683a69a16180e5ec33854795349368d31291526d678b25c4888483569", "passport_series_enc": "\\\\xc30d04070302fe6a727205f955926dd23501ff47e2c5720fdc897405136b6fd4bfd52bdf4bc2539eed197ae30f25ced5fa8d0be1af2f826cb112c80d98dc6b1ea2e24905c2e8"}
8	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	7	{"email": "***", "phone": "***", "address": "***", "person_id": 7, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 7, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302b9ad348f6f35b03a79d237011082a2990793a61b9db542e58b7696256ae0ff75b2f7735457fae25497c75005de2a7c7e26dd072d53a36b5f69dc325c487e13929c79", "passport_series_enc": "\\\\xc30d04070302cfd327786ae3efea7fd235018f7796c2ee222fec5e067f592d530b56aae05e20a5c71e758e4aedafe140a5aed9eb70130b94baa141287caae0b62a10f4e236b6"}
9	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	8	{"email": "***", "phone": "***", "address": "***", "person_id": 8, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 8, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302d91160131a9ecd456bd23701b97738561e651f576ea02af5dc45d19a7eadcfc2c81ff18c63997a2f0ba55a72b64f54b3978a5c581e6f92e08fff0dde89157ccc1f66", "passport_series_enc": "\\\\xc30d04070302ad4ef594d356af7e7ed23501476bb300658f524ae428b5a1c9c0c09777fa9f4ff1e90754bbd69433a2123e9652379c37e2bf5f40fb26c9592c92fae3b40a3b07"}
10	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	9	{"email": "***", "phone": "***", "address": "***", "person_id": 9, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 9, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302fc2e4fe67667719979d23701308ab5eed9c38f5b3250d9bde336a89b579df447073ca6f5369bcd6a98e70855bae26e91aba8d33f80d3ebea99d3ad28be0df31398c8", "passport_series_enc": "\\\\xc30d04070302c95010d2c06e30f66ad2350129baa2250812bd5304e88045d1f199284df26c33f4087e1e28aa9be4132fa38e5f5147edbdb228bbf22440c0f70b9d4e1bf7e2be"}
11	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	10	{"email": "***", "phone": "***", "address": "***", "person_id": 10, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 10, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030292ebc7f5cc80107f7ed237017328cb8bc583730592e6ba559ffc9fda3afa13736af3229cd46f3387cdcf1037cd333b79037464ea5f7aa7bcc5d6d1f204a0bed7d85b", "passport_series_enc": "\\\\xc30d0407030267210d7620eb35ad75d235014767fc4a7aeeb07aa484b87e165e3758c324c0b3237622c2eed9d3ee0f0135a7a6df28a4ba315966b17409527b36582fa4e0a169"}
12	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	11	{"email": "***", "phone": "***", "address": "***", "person_id": 11, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 11, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703024039f74cb8b8d7316fd23701588bcdcb13274d16684a02ec86647c5264a616a6f34c823a96894543e8a27e5895339b6fd57814e0313d7e509c1661cc7ea8f94b071f", "passport_series_enc": "\\\\xc30d04070302cfb5720d5c5db1a268d23501700019d86fcd3f848004c6588dab568ac4896d9db8f4bf32ade62da3366f89d1cdfb5e8db376db3320b493e859be2cd77a7ecb6d"}
13	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	12	{"email": "***", "phone": "***", "address": "***", "person_id": 12, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 12, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703024ccad9d2d58f22a775d23701f669cabf57cd529700cd7ff3afcfac6baf264860b5e232a747d37151bd2d176530acd90c40129798045a97ae80e10e35ff1200e0a47e", "passport_series_enc": "\\\\xc30d0407030252e86b323de7cf6e76d23501ea1f001dc608798fdee9e3e5b209fd68db4715e5adb352b2ef104e49a7df77d4b80b05f2e7e0c921c06ee3959eabc1f195e4b043"}
14	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	13	{"email": "***", "phone": "***", "address": "***", "person_id": 13, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 13, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302f9d63f0225b460196bd237018b764c71d38d9dfdb722569620efedb0222e733f2109af08705084460d5caa38baf23ba84a1de644918a064a7314414a4ed0699ea4b4", "passport_series_enc": "\\\\xc30d04070302234230d718e3bbd567d23501c05c0a70f8b32b0791ed24040f11bb0ecf291bb3e18930c1528fdb9fadf2b74abf0b88056a2e594fc752ff6384e39d6ffcec26ba"}
15	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	14	{"email": "***", "phone": "***", "address": "***", "person_id": 14, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 14, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302eea5a91e6f0826677cd237014e13d0ee1168583caa53e8d6611eb4ba9616a94d58a6fb32bc4164926f66a4ae0b3ffc6e59ac18f35e60959c72e169da2e1c93369fc5", "passport_series_enc": "\\\\xc30d04070302dc52440e3b9ce69a71d23501d39e93465b02a64606016c0c35bf9931a2de1b281026286775f09a1ed62802020040fe9d1917d07c3d094299124a845361c83e82"}
16	2026-09-21 16:39:57.37515+07	postgres	app	personal_files	UPDATE	15	{"email": "***", "phone": "***", "address": "***", "person_id": 15, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": null, "passport_series_enc": null}	{"email": "***", "phone": "***", "address": "***", "person_id": 15, "birth_date": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030241b062a866fa4b0d6ed2370182f21642b5207a9c75119052a8028b6712829e0d02ac4fc45b9ebde777941239088a03eba77eab7e4325fa41b8ac72ba3b15b947fb5d", "passport_series_enc": "\\\\xc30d0407030258b25a9a777eeca86ed235013d2202dbaad26c74a61e7cbc664318aaa055e186fb04ff130762c634b81f954b5c8e702f386e452a52f568097a2e0cb6d80a8576"}
17	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	1	{"email": "***", "phone": "***", "address": "***", "person_id": 1, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302f130ffb1bc13409967d237017e0b9904cf4d5f6176a32f7697bf03314b1f77538c1852b99cdf50b739ce4d8b78b95ad7b8f80899a52d7029e4ed0879f22a476913c4", "passport_series_enc": "\\\\xc30d040703024c28919d3b913e957fd23501b1a165986d957f4ae8cdba6ffc02ab4e26f21bf9b4b1db62a29ac0b62f345cd8b095b10032fd9564fa100dba9a0da380c5b78af5"}	{"email": "***", "phone": "***", "address": "***", "person_id": 1, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302f130ffb1bc13409967d237017e0b9904cf4d5f6176a32f7697bf03314b1f77538c1852b99cdf50b739ce4d8b78b95ad7b8f80899a52d7029e4ed0879f22a476913c4", "passport_series_enc": "\\\\xc30d040703024c28919d3b913e957fd23501b1a165986d957f4ae8cdba6ffc02ab4e26f21bf9b4b1db62a29ac0b62f345cd8b095b10032fd9564fa100dba9a0da380c5b78af5"}
18	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	2	{"email": "***", "phone": "***", "address": "***", "person_id": 2, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703022041e7b79f2459e86fd23701081ed7f6b4ea0ea741c3fd0e582af401d1c1362f7c32abf3ff68c8017f45737131de8294dbc484a7355188428acd6bef153480bb3ee3", "passport_series_enc": "\\\\xc30d0407030207721de8e71f394573d235010a629855ea5ba0e4f51d432e3657edd85e26c57e57ee41c187b7884ce14036ee27583d98c5d40db52f91ffd6f9a29c7499abb1df"}	{"email": "***", "phone": "***", "address": "***", "person_id": 2, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703022041e7b79f2459e86fd23701081ed7f6b4ea0ea741c3fd0e582af401d1c1362f7c32abf3ff68c8017f45737131de8294dbc484a7355188428acd6bef153480bb3ee3", "passport_series_enc": "\\\\xc30d0407030207721de8e71f394573d235010a629855ea5ba0e4f51d432e3657edd85e26c57e57ee41c187b7884ce14036ee27583d98c5d40db52f91ffd6f9a29c7499abb1df"}
19	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	3	{"email": "***", "phone": "***", "address": "***", "person_id": 3, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302f2e2752945ba80de74d237012a4bc0340560a20995aee72475e77be4c379f23bfd6b274f2bbd3a7714bda3c8539daa78064b71c0c5b4530b3740fc68d09aa00fb34f", "passport_series_enc": "\\\\xc30d04070302bbf8a4a2519d72f17cd235011a4b321e10942f1b450af4c553bb6b1315b32232146725b8bc5e4daa1b4bdf371a711aa1f89f97e02c70676ab147ff59d13db1db"}	{"email": "***", "phone": "***", "address": "***", "person_id": 3, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302f2e2752945ba80de74d237012a4bc0340560a20995aee72475e77be4c379f23bfd6b274f2bbd3a7714bda3c8539daa78064b71c0c5b4530b3740fc68d09aa00fb34f", "passport_series_enc": "\\\\xc30d04070302bbf8a4a2519d72f17cd235011a4b321e10942f1b450af4c553bb6b1315b32232146725b8bc5e4daa1b4bdf371a711aa1f89f97e02c70676ab147ff59d13db1db"}
20	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	4	{"email": "***", "phone": "***", "address": "***", "person_id": 4, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030255a001b5e9ce07b774d23701e2040d701811cda666789c8d332dde4516364656f03c48550769c4c2bc91a746d12407d7540854b416eedeea9fc7a67538e48135b53e", "passport_series_enc": "\\\\xc30d04070302fec2aa852a00878d79d235017403231b1ad33b3b4990dadef7eac266ff05acc40749a41d82b5b78bb02b4980570a425b2eefc13a76abb4ee5930e134fad63c38"}	{"email": "***", "phone": "***", "address": "***", "person_id": 4, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030255a001b5e9ce07b774d23701e2040d701811cda666789c8d332dde4516364656f03c48550769c4c2bc91a746d12407d7540854b416eedeea9fc7a67538e48135b53e", "passport_series_enc": "\\\\xc30d04070302fec2aa852a00878d79d235017403231b1ad33b3b4990dadef7eac266ff05acc40749a41d82b5b78bb02b4980570a425b2eefc13a76abb4ee5930e134fad63c38"}
21	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	5	{"email": "***", "phone": "***", "address": "***", "person_id": 5, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030252ba14dc9b990a7d77d23701971e1ceab891a78f35721ff0fc83c90d6f485b9d7cb49882d6af9ce06974dd31576abe822648c560a6874256c3d6a8367fe4606148f3", "passport_series_enc": "\\\\xc30d0407030232de43f427e4b9ff60d235014a662d9d7ab320c8ff9c92db9704927ae66f4b38fd11c195338642c26700415268ab00dfdf004afbe992141a545d0734886dbd76"}	{"email": "***", "phone": "***", "address": "***", "person_id": 5, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030252ba14dc9b990a7d77d23701971e1ceab891a78f35721ff0fc83c90d6f485b9d7cb49882d6af9ce06974dd31576abe822648c560a6874256c3d6a8367fe4606148f3", "passport_series_enc": "\\\\xc30d0407030232de43f427e4b9ff60d235014a662d9d7ab320c8ff9c92db9704927ae66f4b38fd11c195338642c26700415268ab00dfdf004afbe992141a545d0734886dbd76"}
22	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	6	{"email": "***", "phone": "***", "address": "***", "person_id": 6, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703021683b3e8bd96532372d237015daebd5ec7e591eea3822403edb2aa0e24257078d69bef2c7b6683a69a16180e5ec33854795349368d31291526d678b25c4888483569", "passport_series_enc": "\\\\xc30d04070302fe6a727205f955926dd23501ff47e2c5720fdc897405136b6fd4bfd52bdf4bc2539eed197ae30f25ced5fa8d0be1af2f826cb112c80d98dc6b1ea2e24905c2e8"}	{"email": "***", "phone": "***", "address": "***", "person_id": 6, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703021683b3e8bd96532372d237015daebd5ec7e591eea3822403edb2aa0e24257078d69bef2c7b6683a69a16180e5ec33854795349368d31291526d678b25c4888483569", "passport_series_enc": "\\\\xc30d04070302fe6a727205f955926dd23501ff47e2c5720fdc897405136b6fd4bfd52bdf4bc2539eed197ae30f25ced5fa8d0be1af2f826cb112c80d98dc6b1ea2e24905c2e8"}
60	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	12	{"email": "***", "phone": "***", "address": "***", "person_id": 12, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 12, "birth_date": "***", "segment_id": 1, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
23	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	7	{"email": "***", "phone": "***", "address": "***", "person_id": 7, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302b9ad348f6f35b03a79d237011082a2990793a61b9db542e58b7696256ae0ff75b2f7735457fae25497c75005de2a7c7e26dd072d53a36b5f69dc325c487e13929c79", "passport_series_enc": "\\\\xc30d04070302cfd327786ae3efea7fd235018f7796c2ee222fec5e067f592d530b56aae05e20a5c71e758e4aedafe140a5aed9eb70130b94baa141287caae0b62a10f4e236b6"}	{"email": "***", "phone": "***", "address": "***", "person_id": 7, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302b9ad348f6f35b03a79d237011082a2990793a61b9db542e58b7696256ae0ff75b2f7735457fae25497c75005de2a7c7e26dd072d53a36b5f69dc325c487e13929c79", "passport_series_enc": "\\\\xc30d04070302cfd327786ae3efea7fd235018f7796c2ee222fec5e067f592d530b56aae05e20a5c71e758e4aedafe140a5aed9eb70130b94baa141287caae0b62a10f4e236b6"}
24	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	8	{"email": "***", "phone": "***", "address": "***", "person_id": 8, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302d91160131a9ecd456bd23701b97738561e651f576ea02af5dc45d19a7eadcfc2c81ff18c63997a2f0ba55a72b64f54b3978a5c581e6f92e08fff0dde89157ccc1f66", "passport_series_enc": "\\\\xc30d04070302ad4ef594d356af7e7ed23501476bb300658f524ae428b5a1c9c0c09777fa9f4ff1e90754bbd69433a2123e9652379c37e2bf5f40fb26c9592c92fae3b40a3b07"}	{"email": "***", "phone": "***", "address": "***", "person_id": 8, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302d91160131a9ecd456bd23701b97738561e651f576ea02af5dc45d19a7eadcfc2c81ff18c63997a2f0ba55a72b64f54b3978a5c581e6f92e08fff0dde89157ccc1f66", "passport_series_enc": "\\\\xc30d04070302ad4ef594d356af7e7ed23501476bb300658f524ae428b5a1c9c0c09777fa9f4ff1e90754bbd69433a2123e9652379c37e2bf5f40fb26c9592c92fae3b40a3b07"}
25	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	9	{"email": "***", "phone": "***", "address": "***", "person_id": 9, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302fc2e4fe67667719979d23701308ab5eed9c38f5b3250d9bde336a89b579df447073ca6f5369bcd6a98e70855bae26e91aba8d33f80d3ebea99d3ad28be0df31398c8", "passport_series_enc": "\\\\xc30d04070302c95010d2c06e30f66ad2350129baa2250812bd5304e88045d1f199284df26c33f4087e1e28aa9be4132fa38e5f5147edbdb228bbf22440c0f70b9d4e1bf7e2be"}	{"email": "***", "phone": "***", "address": "***", "person_id": 9, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302fc2e4fe67667719979d23701308ab5eed9c38f5b3250d9bde336a89b579df447073ca6f5369bcd6a98e70855bae26e91aba8d33f80d3ebea99d3ad28be0df31398c8", "passport_series_enc": "\\\\xc30d04070302c95010d2c06e30f66ad2350129baa2250812bd5304e88045d1f199284df26c33f4087e1e28aa9be4132fa38e5f5147edbdb228bbf22440c0f70b9d4e1bf7e2be"}
26	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	10	{"email": "***", "phone": "***", "address": "***", "person_id": 10, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030292ebc7f5cc80107f7ed237017328cb8bc583730592e6ba559ffc9fda3afa13736af3229cd46f3387cdcf1037cd333b79037464ea5f7aa7bcc5d6d1f204a0bed7d85b", "passport_series_enc": "\\\\xc30d0407030267210d7620eb35ad75d235014767fc4a7aeeb07aa484b87e165e3758c324c0b3237622c2eed9d3ee0f0135a7a6df28a4ba315966b17409527b36582fa4e0a169"}	{"email": "***", "phone": "***", "address": "***", "person_id": 10, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030292ebc7f5cc80107f7ed237017328cb8bc583730592e6ba559ffc9fda3afa13736af3229cd46f3387cdcf1037cd333b79037464ea5f7aa7bcc5d6d1f204a0bed7d85b", "passport_series_enc": "\\\\xc30d0407030267210d7620eb35ad75d235014767fc4a7aeeb07aa484b87e165e3758c324c0b3237622c2eed9d3ee0f0135a7a6df28a4ba315966b17409527b36582fa4e0a169"}
27	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	11	{"email": "***", "phone": "***", "address": "***", "person_id": 11, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703024039f74cb8b8d7316fd23701588bcdcb13274d16684a02ec86647c5264a616a6f34c823a96894543e8a27e5895339b6fd57814e0313d7e509c1661cc7ea8f94b071f", "passport_series_enc": "\\\\xc30d04070302cfb5720d5c5db1a268d23501700019d86fcd3f848004c6588dab568ac4896d9db8f4bf32ade62da3366f89d1cdfb5e8db376db3320b493e859be2cd77a7ecb6d"}	{"email": "***", "phone": "***", "address": "***", "person_id": 11, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703024039f74cb8b8d7316fd23701588bcdcb13274d16684a02ec86647c5264a616a6f34c823a96894543e8a27e5895339b6fd57814e0313d7e509c1661cc7ea8f94b071f", "passport_series_enc": "\\\\xc30d04070302cfb5720d5c5db1a268d23501700019d86fcd3f848004c6588dab568ac4896d9db8f4bf32ade62da3366f89d1cdfb5e8db376db3320b493e859be2cd77a7ecb6d"}
28	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	12	{"email": "***", "phone": "***", "address": "***", "person_id": 12, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703024ccad9d2d58f22a775d23701f669cabf57cd529700cd7ff3afcfac6baf264860b5e232a747d37151bd2d176530acd90c40129798045a97ae80e10e35ff1200e0a47e", "passport_series_enc": "\\\\xc30d0407030252e86b323de7cf6e76d23501ea1f001dc608798fdee9e3e5b209fd68db4715e5adb352b2ef104e49a7df77d4b80b05f2e7e0c921c06ee3959eabc1f195e4b043"}	{"email": "***", "phone": "***", "address": "***", "person_id": 12, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d040703024ccad9d2d58f22a775d23701f669cabf57cd529700cd7ff3afcfac6baf264860b5e232a747d37151bd2d176530acd90c40129798045a97ae80e10e35ff1200e0a47e", "passport_series_enc": "\\\\xc30d0407030252e86b323de7cf6e76d23501ea1f001dc608798fdee9e3e5b209fd68db4715e5adb352b2ef104e49a7df77d4b80b05f2e7e0c921c06ee3959eabc1f195e4b043"}
29	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	13	{"email": "***", "phone": "***", "address": "***", "person_id": 13, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302f9d63f0225b460196bd237018b764c71d38d9dfdb722569620efedb0222e733f2109af08705084460d5caa38baf23ba84a1de644918a064a7314414a4ed0699ea4b4", "passport_series_enc": "\\\\xc30d04070302234230d718e3bbd567d23501c05c0a70f8b32b0791ed24040f11bb0ecf291bb3e18930c1528fdb9fadf2b74abf0b88056a2e594fc752ff6384e39d6ffcec26ba"}	{"email": "***", "phone": "***", "address": "***", "person_id": 13, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302f9d63f0225b460196bd237018b764c71d38d9dfdb722569620efedb0222e733f2109af08705084460d5caa38baf23ba84a1de644918a064a7314414a4ed0699ea4b4", "passport_series_enc": "\\\\xc30d04070302234230d718e3bbd567d23501c05c0a70f8b32b0791ed24040f11bb0ecf291bb3e18930c1528fdb9fadf2b74abf0b88056a2e594fc752ff6384e39d6ffcec26ba"}
30	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	14	{"email": "***", "phone": "***", "address": "***", "person_id": 14, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302eea5a91e6f0826677cd237014e13d0ee1168583caa53e8d6611eb4ba9616a94d58a6fb32bc4164926f66a4ae0b3ffc6e59ac18f35e60959c72e169da2e1c93369fc5", "passport_series_enc": "\\\\xc30d04070302dc52440e3b9ce69a71d23501d39e93465b02a64606016c0c35bf9931a2de1b281026286775f09a1ed62802020040fe9d1917d07c3d094299124a845361c83e82"}	{"email": "***", "phone": "***", "address": "***", "person_id": 14, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d04070302eea5a91e6f0826677cd237014e13d0ee1168583caa53e8d6611eb4ba9616a94d58a6fb32bc4164926f66a4ae0b3ffc6e59ac18f35e60959c72e169da2e1c93369fc5", "passport_series_enc": "\\\\xc30d04070302dc52440e3b9ce69a71d23501d39e93465b02a64606016c0c35bf9931a2de1b281026286775f09a1ed62802020040fe9d1917d07c3d094299124a845361c83e82"}
31	2026-09-21 19:36:24.275451+07	postgres	app	personal_files	UPDATE	15	{"email": "***", "phone": "***", "address": "***", "person_id": 15, "birth_date": "***", "passport_hash": null, "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030241b062a866fa4b0d6ed2370182f21642b5207a9c75119052a8028b6712829e0d02ac4fc45b9ebde777941239088a03eba77eab7e4325fa41b8ac72ba3b15b947fb5d", "passport_series_enc": "\\\\xc30d0407030258b25a9a777eeca86ed235013d2202dbaad26c74a61e7cbc664318aaa055e186fb04ff130762c634b81f954b5c8e702f386e452a52f568097a2e0cb6d80a8576"}	{"email": "***", "phone": "***", "address": "***", "person_id": 15, "birth_date": "***", "passport_hash": "***", "passport_number": "***", "passport_series": "***", "passport_number_enc": "\\\\xc30d0407030241b062a866fa4b0d6ed2370182f21642b5207a9c75119052a8028b6712829e0d02ac4fc45b9ebde777941239088a03eba77eab7e4325fa41b8ac72ba3b15b947fb5d", "passport_series_enc": "\\\\xc30d0407030258b25a9a777eeca86ed235013d2202dbaad26c74a61e7cbc664318aaa055e186fb04ff130762c634b81f954b5c8e702f386e452a52f568097a2e0cb6d80a8576"}
49	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	1	{"email": "***", "phone": "***", "address": "***", "person_id": 1, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 1, "birth_date": "***", "segment_id": 1, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
50	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	2	{"email": "***", "phone": "***", "address": "***", "person_id": 2, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 2, "birth_date": "***", "segment_id": 1, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
51	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	3	{"email": "***", "phone": "***", "address": "***", "person_id": 3, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 3, "birth_date": "***", "segment_id": 1, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
52	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	4	{"email": "***", "phone": "***", "address": "***", "person_id": 4, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 4, "birth_date": "***", "segment_id": 1, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
53	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	5	{"email": "***", "phone": "***", "address": "***", "person_id": 5, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 5, "birth_date": "***", "segment_id": 1, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
54	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	6	{"email": "***", "phone": "***", "address": "***", "person_id": 6, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 6, "birth_date": "***", "segment_id": 2, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
55	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	7	{"email": "***", "phone": "***", "address": "***", "person_id": 7, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 7, "birth_date": "***", "segment_id": 2, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
56	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	8	{"email": "***", "phone": "***", "address": "***", "person_id": 8, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 8, "birth_date": "***", "segment_id": 3, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
57	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	9	{"email": "***", "phone": "***", "address": "***", "person_id": 9, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 9, "birth_date": "***", "segment_id": 3, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
58	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	10	{"email": "***", "phone": "***", "address": "***", "person_id": 10, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 10, "birth_date": "***", "segment_id": 4, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
59	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	11	{"email": "***", "phone": "***", "address": "***", "person_id": 11, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 11, "birth_date": "***", "segment_id": 1, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
61	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	13	{"email": "***", "phone": "***", "address": "***", "person_id": 13, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 13, "birth_date": "***", "segment_id": 2, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
62	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	14	{"email": "***", "phone": "***", "address": "***", "person_id": 14, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 14, "birth_date": "***", "segment_id": 3, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
63	2026-11-09 15:29:17.866969+07	postgres	app	personal_files	UPDATE	15	{"email": "***", "phone": "***", "address": "***", "person_id": 15, "birth_date": "***", "segment_id": null, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}	{"email": "***", "phone": "***", "address": "***", "person_id": 15, "birth_date": "***", "segment_id": 4, "passport_hash": "***", "passport_number": "***", "passport_series": "***"}
67	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	4	{"comment": "***", "grade_id": 4, "graded_at": "2026-09-17T10:40:00", "grade_type": "current", "segment_id": null, "grade_value": 5, "enrollment_id": 3}	{"comment": "***", "grade_id": 4, "graded_at": "2026-09-17T10:40:00", "grade_type": "current", "segment_id": 1, "grade_value": 5, "enrollment_id": 3}
68	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	3	{"comment": "***", "grade_id": 3, "graded_at": "2026-09-08T12:35:00", "grade_type": "current", "segment_id": null, "grade_value": 5, "enrollment_id": 4}	{"comment": "***", "grade_id": 3, "graded_at": "2026-09-08T12:35:00", "grade_type": "current", "segment_id": 1, "grade_value": 5, "enrollment_id": 4}
69	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	2	{"comment": "***", "grade_id": 2, "graded_at": "2026-09-10T14:15:00", "grade_type": "current", "segment_id": null, "grade_value": 5, "enrollment_id": 5}	{"comment": "***", "grade_id": 2, "graded_at": "2026-09-10T14:15:00", "grade_type": "current", "segment_id": 1, "grade_value": 5, "enrollment_id": 5}
70	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	1	{"comment": "***", "grade_id": 1, "graded_at": "2026-09-17T10:45:00", "grade_type": "current", "segment_id": null, "grade_value": 4, "enrollment_id": 6}	{"comment": "***", "grade_id": 1, "graded_at": "2026-09-17T10:45:00", "grade_type": "current", "segment_id": 1, "grade_value": 4, "enrollment_id": 6}
71	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	9	{"comment": "***", "grade_id": 9, "graded_at": "2026-09-09T11:20:00", "grade_type": "current", "segment_id": null, "grade_value": 4, "enrollment_id": 7}	{"comment": "***", "grade_id": 9, "graded_at": "2026-09-09T11:20:00", "grade_type": "current", "segment_id": 1, "grade_value": 4, "enrollment_id": 7}
72	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	8	{"comment": "***", "grade_id": 8, "graded_at": "2026-09-11T15:00:00", "grade_type": "current", "segment_id": null, "grade_value": 3, "enrollment_id": 8}	{"comment": "***", "grade_id": 8, "graded_at": "2026-09-11T15:00:00", "grade_type": "current", "segment_id": 1, "grade_value": 3, "enrollment_id": 8}
73	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	10	{"comment": "***", "grade_id": 10, "graded_at": "2026-09-14T13:10:00", "grade_type": "current", "segment_id": null, "grade_value": 5, "enrollment_id": 9}	{"comment": "***", "grade_id": 10, "graded_at": "2026-09-14T13:10:00", "grade_type": "current", "segment_id": 1, "grade_value": 5, "enrollment_id": 9}
74	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	13	{"comment": "***", "grade_id": 13, "graded_at": "2026-09-07T09:30:00", "grade_type": "current", "segment_id": null, "grade_value": 4, "enrollment_id": 10}	{"comment": "***", "grade_id": 13, "graded_at": "2026-09-07T09:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 10}
79	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	19	{"comment": "***", "grade_id": 19, "graded_at": "2026-06-18T10:30:00", "grade_type": "exam", "segment_id": null, "grade_value": 5, "enrollment_id": 15}	{"comment": "***", "grade_id": 19, "graded_at": "2026-06-18T10:30:00", "grade_type": "exam", "segment_id": 3, "grade_value": 5, "enrollment_id": 15}
80	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	18	{"comment": "***", "grade_id": 18, "graded_at": "2026-06-18T11:00:00", "grade_type": "final", "segment_id": null, "grade_value": 5, "enrollment_id": 15}	{"comment": "***", "grade_id": 18, "graded_at": "2026-06-18T11:00:00", "grade_type": "final", "segment_id": 3, "grade_value": 5, "enrollment_id": 15}
81	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	17	{"comment": "***", "grade_id": 17, "graded_at": "2026-06-22T09:30:00", "grade_type": "exam", "segment_id": null, "grade_value": 4, "enrollment_id": 16}	{"comment": "***", "grade_id": 17, "graded_at": "2026-06-22T09:30:00", "grade_type": "exam", "segment_id": 3, "grade_value": 4, "enrollment_id": 16}
82	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	16	{"comment": "***", "grade_id": 16, "graded_at": "2026-06-22T10:00:00", "grade_type": "final", "segment_id": null, "grade_value": 4, "enrollment_id": 16}	{"comment": "***", "grade_id": 16, "graded_at": "2026-06-22T10:00:00", "grade_type": "final", "segment_id": 3, "grade_value": 4, "enrollment_id": 16}
83	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	20	{"comment": "***", "grade_id": 20, "graded_at": "2026-06-20T12:00:00", "grade_type": "final", "segment_id": null, "grade_value": 5, "enrollment_id": 17}	{"comment": "***", "grade_id": 20, "graded_at": "2026-06-20T12:00:00", "grade_type": "final", "segment_id": 3, "grade_value": 5, "enrollment_id": 17}
84	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	23	{"comment": "***", "grade_id": 23, "graded_at": "2026-09-09T15:20:00", "grade_type": "current", "segment_id": null, "grade_value": 4, "enrollment_id": 18}	{"comment": "***", "grade_id": 23, "graded_at": "2026-09-09T15:20:00", "grade_type": "current", "segment_id": 4, "grade_value": 4, "enrollment_id": 18}
85	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	22	{"comment": "***", "grade_id": 22, "graded_at": "2026-09-14T16:00:00", "grade_type": "current", "segment_id": null, "grade_value": 3, "enrollment_id": 19}	{"comment": "***", "grade_id": 22, "graded_at": "2026-09-14T16:00:00", "grade_type": "current", "segment_id": 4, "grade_value": 3, "enrollment_id": 19}
86	2026-11-09 15:35:09.023397+07	postgres	app	grades	UPDATE	21	{"comment": "***", "grade_id": 21, "graded_at": "2026-09-18T09:45:00", "grade_type": "current", "segment_id": null, "grade_value": 5, "enrollment_id": 20}	{"comment": "***", "grade_id": 21, "graded_at": "2026-09-18T09:45:00", "grade_type": "current", "segment_id": 4, "grade_value": 5, "enrollment_id": 20}
88	2026-11-09 18:27:54.729022+07	postgres	app	grades	INSERT	27	\N	{"comment": "***", "grade_id": 27, "graded_at": "2026-11-09T18:27:54.729022", "grade_type": "final", "segment_id": 2, "grade_value": 5, "enrollment_id": 10}
89	2026-11-09 18:32:14.427157+07	postgres	app	grades	DELETE	27	{"comment": "***", "grade_id": 27, "graded_at": "2026-11-09T18:27:54.729022", "grade_type": "final", "segment_id": 2, "grade_value": 5, "enrollment_id": 10}	\N
98	2026-11-15 18:25:09.08465+07	test_writer	app	grades	UPDATE	11	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}
99	2026-11-15 18:31:28.793537+07	test_writer	app	grades	UPDATE	11	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}
100	2026-11-15 18:34:38.342724+07	test_writer	app	grades	INSERT	32	\N	{"comment": "***", "grade_id": 32, "graded_at": "2026-11-15T18:34:38.342724", "grade_type": "current", "segment_id": 2, "grade_value": 5, "enrollment_id": 10}
101	2026-11-15 18:34:38.342724+07	test_writer	app	grades	DELETE	32	{"comment": "***", "grade_id": 32, "graded_at": "2026-11-15T18:34:38.342724", "grade_type": "current", "segment_id": 2, "grade_value": 5, "enrollment_id": 10}	\N
103	2026-11-15 23:38:10.952883+07	test_writer	app	grades	UPDATE	11	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}
104	2026-11-15 23:44:48.143707+07	test_writer	app	grades	UPDATE	11	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}
105	2026-12-02 00:41:18.455592+07	postgres	app	grades	INSERT	33	\N	{"comment": "***", "grade_id": 33, "graded_at": "2026-12-02T00:41:18.455592", "grade_type": "current", "segment_id": 2, "grade_value": 5, "enrollment_id": 10}
106	2026-12-02 00:41:18.455592+07	postgres	app	grades	INSERT	34	\N	{"comment": "***", "grade_id": 34, "graded_at": "2026-12-02T00:41:18.455592", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 10}
107	2026-12-02 00:41:52.158094+07	test_writer	app	grades	DELETE	33	{"comment": "***", "grade_id": 33, "graded_at": "2026-12-02T00:41:18.455592", "grade_type": "current", "segment_id": 2, "grade_value": 5, "enrollment_id": 10}	\N
108	2026-12-02 00:57:23.602421+07	postgres	app	grades	DELETE	34	{"comment": "***", "grade_id": 34, "graded_at": "2026-12-02T00:41:18.455592", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 10}	\N
\.


--
-- TOC entry 5446 (class 0 OID 19489)
-- Dependencies: 254
-- Data for Name: function_calls; Type: TABLE DATA; Schema: audit; Owner: postgres
--

COPY audit.function_calls (call_id, call_time, function_name, caller_role, input_params, success, error_message) FROM stdin;
6	2026-10-07 00:41:37.506402+07	app.delete_grade	postgres	{"grade_id": 25}	t	\N
7	2026-10-07 00:48:41.116785+07	app.delete_grade	postgres	{"grade_id": 16}	f	Удаление итоговой оценки запрещено
8	2026-10-07 01:08:29.864067+07	app.enroll_student	postgres	{"student_id": 1, "course_offering_id": 18}	t	\N
14	2026-10-07 12:31:22.025262+07	app.delete_grade	postgres	{"grade_id": 26}	t	\N
15	2026-10-07 12:33:56.088126+07	app.delete_grade	postgres	{"grade_id": 16}	f	Удаление итоговой оценки запрещено
16	2026-10-07 12:38:56.325293+07	app.enroll_student	postgres	{"student_id": 1, "course_offering_id": 19}	t	\N
21	2026-11-09 18:29:44.75474+07	app.delete_grade	test_writer	{"grade_id": 27}	f	Удаление итоговой оценки запрещено
22	2026-11-09 18:36:54.436081+07	app.enroll_student	test_writer	{"student_id": 1, "course_offering_id": 7}	f	Студент не найден или нет доступа
28	2026-11-09 21:57:26.261836+07	app.enroll_student	test_writer	{"student_id": 6, "course_offering_id": 10}	f	Студент уже записан
30	2026-11-15 18:37:36.564928+07	app.delete_grade	test_writer	{"grade_id": 32}	t	\N
31	2026-12-02 00:42:37.555776+07	app.delete_grade	test_writer	{"grade_id": 33}	t	\N
1	2026-10-07 00:09:02.27972+07	app.update_person_contacts	postgres	{"email": "***", "phone": "***", "person_id": 1}	t	\N
2	2026-10-07 00:13:46.42553+07	app.update_person_contacts	postgres	{"email": "***", "phone": "***", "person_id": 1}	f	Некорректный формат телефона
3	2026-10-07 00:16:50.797724+07	app.update_person_contacts	postgres	{"email": "***", "phone": "***", "person_id": 1}	f	Некорректный формат email
12	2026-10-07 12:23:14.782365+07	app.update_person_contacts	postgres	{"email": "***", "phone": "***", "person_id": 1}	t	\N
13	2026-10-07 12:27:08.178346+07	app.update_person_contacts	postgres	{"email": "***", "phone": "***", "person_id": 1}	f	Некорректный формат email
24	2026-11-09 18:57:18.275944+07	app.update_person_contacts	test_writer	{"email": "***", "phone": "***", "person_id": 1}	f	Персональное дело не найдено или нет доступа
5	2026-10-07 00:33:03.309706+07	app.delete_grade	postgres	{"grade_id": 25}	f	Ошибка выполнения операции
9	2026-10-07 11:17:07.13926+07	app.enroll_student	postgres	{"student_id": 1, "course_offering_id": 18}	f	Ошибка выполнения операции
10	2026-10-07 11:21:06.644793+07	app.enroll_student	postgres	{"student_id": 999999, "course_offering_id": 18}	f	Ошибка выполнения операции
11	2026-10-07 11:24:26.889115+07	app.enroll_student	postgres	{"student_id": 3, "course_offering_id": 18}	f	Ошибка выполнения операции
17	2026-10-07 12:41:19.75889+07	app.enroll_student	postgres	{"student_id": 1, "course_offering_id": 19}	f	Ошибка выполнения операции
18	2026-10-07 12:43:03.433738+07	app.enroll_student	postgres	{"student_id": 3, "course_offering_id": 19}	f	Ошибка выполнения операции
4	2026-10-07 00:20:02.799101+07	app.update_person_contacts	postgres	{"email": "***", "phone": "***", "person_id": 999999}	f	Ошибка выполнения операции
\.


--
-- TOC entry 5438 (class 0 OID 19373)
-- Dependencies: 246
-- Data for Name: login_log; Type: TABLE DATA; Schema: audit; Owner: postgres
--

COPY audit.login_log (login_id, login_time, username, client_ip) FROM stdin;
1	2026-09-21 00:30:13.035637+07	postgres	::1
2	2026-09-21 00:30:24.366869+07	postgres	::1
3	2026-09-21 13:28:01.743829+07	postgres	::1
4	2026-09-21 13:28:08.856841+07	postgres	::1
5	2026-09-21 13:28:08.866268+07	postgres	::1
6	2026-09-21 13:28:11.050642+07	postgres	::1
7	2026-09-21 13:31:05.285356+07	postgres	::1
8	2026-09-21 13:31:11.196606+07	postgres	::1
9	2026-09-21 13:31:42.559763+07	postgres	::1
10	2026-09-21 13:31:46.080281+07	postgres	::1
11	2026-09-21 13:32:30.720054+07	postgres	::1
12	2026-09-21 14:00:20.822752+07	postgres	::1
13	2026-09-21 14:00:22.059326+07	postgres	::1
14	2026-09-21 14:00:26.240479+07	postgres	::1
15	2026-09-21 14:00:36.701858+07	postgres	::1
16	2026-09-21 14:00:44.471297+07	postgres	::1
17	2026-09-21 15:15:33.550859+07	postgres	::1
18	2026-09-21 16:18:36.259023+07	postgres	::1
19	2026-09-21 16:18:57.128636+07	postgres	::1
20	2026-09-21 16:20:09.148236+07	student_sokolov	::1
21	2026-09-21 16:20:09.261428+07	postgres	::1
22	2026-09-21 16:21:34.049839+07	postgres	::1
23	2026-09-21 16:21:50.281849+07	postgres	::1
24	2026-09-21 16:22:01.237082+07	postgres	::1
25	2026-09-21 16:22:37.119101+07	teacher_zakharov	::1
26	2026-09-21 16:22:37.229528+07	postgres	::1
27	2026-09-21 16:24:10.61595+07	postgres	::1
28	2026-09-21 16:24:27.757917+07	postgres	::1
29	2026-09-21 16:24:38.328599+07	student_sokolov	::1
30	2026-09-21 16:24:38.415751+07	postgres	::1
31	2026-09-21 16:27:34.515407+07	postgres	::1
32	2026-09-21 19:52:38.144256+07	postgres	::1
33	2026-09-21 19:53:09.562587+07	test_reader	::1
34	2026-09-21 19:53:09.754086+07	postgres	::1
35	2026-09-21 20:12:35.152298+07	postgres	::1
36	2026-09-21 20:12:55.261506+07	postgres	::1
37	2026-09-21 20:13:59.838436+07	test_writer	::1
38	2026-09-21 20:13:59.956841+07	postgres	::1
39	2026-09-21 21:39:24.080565+07	postgres	::1
40	2026-09-21 21:39:52.848972+07	postgres	::1
41	2026-09-21 21:40:14.190207+07	test_auditor	::1
42	2026-09-21 21:40:14.308629+07	postgres	::1
43	2026-09-21 21:44:47.475885+07	postgres	::1
44	2026-09-21 21:45:03.848928+07	postgres	::1
45	2026-09-21 21:45:47.691882+07	test_dml_admin	::1
46	2026-09-21 21:45:47.785908+07	postgres	::1
47	2026-09-21 21:53:23.233067+07	postgres	::1
48	2026-09-21 21:53:35.765094+07	postgres	::1
49	2026-09-21 21:53:51.766255+07	test_ddl_admin	::1
50	2026-09-21 21:53:51.884215+07	postgres	::1
51	2026-09-21 21:58:48.87377+07	postgres	::1
52	2026-09-21 21:59:13.114914+07	postgres	::1
53	2026-09-21 21:59:26.391654+07	test_security_admin	::1
54	2026-09-21 21:59:26.491285+07	postgres	::1
55	2026-09-21 22:05:17.530049+07	postgres	::1
56	2026-09-22 00:33:52.722175+07	postgres	::1
57	2026-09-22 00:33:58.36967+07	postgres	::1
58	2026-09-22 00:33:58.376257+07	postgres	::1
59	2026-09-22 00:44:01.557282+07	postgres	::1
60	2026-09-22 00:44:28.196895+07	postgres	::1
61	2026-09-22 01:48:58.087244+07	student_sokolov	::1
62	2026-09-22 01:48:58.20502+07	postgres	::1
63	2026-09-22 01:50:30.150558+07	postgres	::1
64	2026-09-22 01:50:41.271848+07	postgres	::1
65	2026-09-22 09:48:12.206309+07	postgres	::1
66	2026-09-22 09:48:15.271092+07	postgres	::1
67	2026-09-22 09:48:15.280161+07	postgres	::1
68	2026-09-22 09:48:30.999248+07	postgres	::1
69	2026-09-22 12:51:29.101717+07	postgres	::1
70	2026-09-22 12:51:43.301262+07	postgres	::1
71	2026-09-22 20:56:38.37853+07	postgres	::1
72	2026-09-22 20:56:38.402946+07	postgres	::1
73	2026-09-22 20:56:47.979192+07	postgres	::1
74	2026-09-22 21:40:40.856241+07	postgres	::1
75	2026-09-22 21:40:45.931397+07	postgres	::1
76	2026-09-25 01:23:28.506496+07	postgres	::1
77	2026-09-25 01:23:34.674985+07	postgres	::1
78	2026-09-25 01:23:34.817982+07	postgres	::1
79	2026-09-25 18:11:22.302695+07	postgres	::1
80	2026-09-25 18:12:21.867922+07	postgres	::1
81	2026-09-25 18:12:21.877978+07	postgres	::1
82	2026-09-26 07:22:18.406902+07	postgres	::1
83	2026-09-26 08:21:31.499015+07	postgres	::1
84	2026-09-26 11:23:41.813896+07	postgres	::1
85	2026-09-26 11:34:33.497145+07	postgres	::1
86	2026-09-26 11:37:55.769412+07	teacher_zakharov	::1
87	2026-09-26 11:37:55.885699+07	postgres	::1
88	2026-09-26 11:40:43.649735+07	postgres	::1
89	2026-09-26 11:40:51.235096+07	postgres	::1
90	2026-09-26 11:41:19.529017+07	teacher_zakharov	::1
91	2026-09-26 11:41:19.621189+07	postgres	::1
92	2026-09-26 11:58:18.829543+07	postgres	::1
93	2026-09-26 11:58:20.530964+07	postgres	::1
94	2026-09-27 20:15:55.790215+07	postgres	::1
95	2026-09-27 20:15:59.562048+07	postgres	::1
96	2026-09-27 20:15:59.561798+07	postgres	::1
97	2026-09-27 20:18:46.80999+07	student_sokolov	::1
98	2026-09-27 20:18:46.909091+07	postgres	::1
99	2026-09-27 20:21:42.577171+07	postgres	::1
100	2026-09-27 20:21:50.555646+07	postgres	::1
101	2026-09-27 20:22:13.618042+07	postgres	::1
102	2026-09-27 20:22:20.771435+07	postgres	::1
103	2026-09-27 20:23:06.421853+07	teacher_zakharov	::1
104	2026-09-27 20:23:06.611651+07	postgres	::1
105	2026-10-06 22:07:28.547218+07	postgres	::1
106	2026-10-06 22:07:33.663056+07	postgres	::1
107	2026-10-06 22:07:33.671382+07	postgres	::1
108	2026-10-07 11:14:48.531441+07	postgres	::1
109	2026-10-07 11:16:57.127954+07	postgres	::1
110	2026-10-07 11:16:57.141867+07	postgres	::1
111	2026-10-09 20:34:13.017833+07	postgres	::1
112	2026-10-09 20:34:17.504804+07	postgres	::1
113	2026-10-09 20:34:17.511176+07	postgres	::1
114	2026-10-10 11:31:21.786972+07	postgres	::1
115	2026-10-10 11:31:24.452951+07	postgres	::1
116	2026-10-10 11:31:24.453094+07	postgres	::1
117	2026-10-13 14:39:48.930086+07	postgres	::1
118	2026-11-09 14:35:24.128746+07	postgres	::1
119	2026-11-09 14:36:12.859119+07	postgres	::1
120	2026-11-09 14:36:14.79662+07	postgres	::1
121	2026-11-09 14:36:14.813435+07	postgres	::1
122	2026-11-09 14:36:25.959706+07	postgres	::1
123	2026-11-09 16:49:30.369578+07	test_writer	::1
124	2026-11-09 16:49:30.595075+07	postgres	::1
125	2026-11-09 17:01:07.025643+07	postgres	::1
126	2026-11-09 17:01:07.365381+07	postgres	::1
127	2026-11-09 17:01:14.34246+07	postgres	::1
128	2026-11-09 17:01:29.776515+07	postgres	::1
129	2026-11-09 17:06:04.283047+07	test_writer	::1
130	2026-11-09 17:06:04.491484+07	postgres	::1
131	2026-11-09 17:15:14.491986+07	postgres	::1
132	2026-11-09 17:15:18.710266+07	postgres	::1
133	2026-11-09 18:16:43.62291+07	test_writer	::1
134	2026-11-09 18:16:43.697907+07	postgres	::1
135	2026-11-09 18:23:17.071108+07	postgres	::1
136	2026-11-09 18:23:17.257766+07	postgres	::1
137	2026-11-09 18:29:20.378005+07	test_writer	::1
138	2026-11-09 18:29:20.446501+07	postgres	::1
139	2026-11-09 18:32:06.091822+07	postgres	::1
140	2026-11-09 18:32:06.161728+07	postgres	::1
141	2026-11-09 18:36:42.284577+07	test_writer	::1
142	2026-11-09 18:36:42.354664+07	postgres	::1
143	2026-11-09 18:39:20.882967+07	postgres	::1
144	2026-11-09 18:39:20.949033+07	postgres	::1
145	2026-11-09 18:44:49.969186+07	test_writer	::1
146	2026-11-09 18:44:50.066159+07	postgres	::1
147	2026-11-09 18:49:12.982591+07	postgres	::1
148	2026-11-09 18:49:13.072167+07	postgres	::1
149	2026-11-09 18:57:06.44409+07	test_writer	::1
150	2026-11-09 18:57:06.53911+07	postgres	::1
151	2026-11-09 19:01:13.521449+07	postgres	::1
152	2026-11-09 19:01:13.590396+07	postgres	::1
153	2026-11-09 19:34:38.483772+07	test_auditor	::1
154	2026-11-09 19:34:38.573049+07	postgres	::1
155	2026-11-09 19:38:12.970065+07	postgres	::1
156	2026-11-09 19:38:13.053136+07	postgres	::1
157	2026-11-09 19:38:24.700345+07	test_auditor	::1
158	2026-11-09 19:38:24.789192+07	postgres	::1
159	2026-11-09 19:43:50.717732+07	postgres	::1
160	2026-11-09 19:43:50.785877+07	postgres	::1
161	2026-11-09 19:54:00.113916+07	test_reader	::1
162	2026-11-09 19:54:00.192569+07	postgres	::1
163	2026-11-09 19:57:58.549493+07	test_auditor	::1
164	2026-11-09 19:57:58.625248+07	postgres	::1
165	2026-11-09 20:00:47.125443+07	postgres	::1
166	2026-11-09 20:00:47.19642+07	postgres	::1
167	2026-11-09 20:03:02.439828+07	test_reader	::1
168	2026-11-09 20:03:02.514801+07	postgres	::1
169	2026-11-09 20:05:34.381613+07	test_auditor	::1
170	2026-11-09 20:05:34.494314+07	postgres	::1
171	2026-11-09 20:08:29.564265+07	postgres	::1
172	2026-11-09 20:08:29.74337+07	postgres	::1
173	2026-11-09 20:10:42.027258+07	test_reader	::1
174	2026-11-09 20:10:42.239589+07	postgres	::1
175	2026-11-09 20:13:36.218227+07	test_auditor	::1
176	2026-11-09 20:13:36.287954+07	postgres	::1
177	2026-11-09 20:15:58.833607+07	postgres	::1
178	2026-11-09 20:15:58.906404+07	postgres	::1
179	2026-11-09 20:17:18.438222+07	test_reader	::1
180	2026-11-09 20:17:18.510385+07	postgres	::1
181	2026-11-09 20:20:15.376529+07	test_auditor	::1
182	2026-11-09 20:20:15.448882+07	postgres	::1
183	2026-11-09 20:52:34.680968+07	postgres	::1
184	2026-11-09 20:58:30.26942+07	postgres	::1
185	2026-11-09 20:58:39.742147+07	postgres	::1
186	2026-11-09 20:58:39.83616+07	postgres	::1
187	2026-11-09 21:01:22.536933+07	test_reader	::1
188	2026-11-09 21:01:22.650243+07	postgres	::1
189	2026-11-09 21:04:16.178713+07	test_auditor	::1
190	2026-11-09 21:04:16.294822+07	postgres	::1
191	2026-11-09 21:07:51.092203+07	postgres	::1
192	2026-11-09 21:07:51.202402+07	postgres	::1
193	2026-11-09 21:10:13.353762+07	test_auditor	::1
194	2026-11-09 21:10:13.466285+07	postgres	::1
195	2026-11-09 21:14:37.382181+07	test_reader	::1
196	2026-11-09 21:14:37.50869+07	postgres	::1
197	2026-11-09 21:18:10.19886+07	test_writer	::1
198	2026-11-09 21:18:10.420062+07	postgres	::1
199	2026-11-09 21:22:09.683465+07	postgres	::1
200	2026-11-09 21:22:09.836081+07	postgres	::1
201	2026-11-09 21:23:55.204426+07	student_sokolov	::1
202	2026-11-09 21:23:55.32022+07	postgres	::1
203	2026-11-09 21:27:17.866292+07	teacher_zakharov	::1
204	2026-11-09 21:27:17.955153+07	postgres	::1
205	2026-11-09 21:31:19.195962+07	test_writer	::1
206	2026-11-09 21:31:19.376262+07	postgres	::1
207	2026-11-09 21:37:34.814663+07	postgres	::1
208	2026-11-09 21:37:34.905565+07	postgres	::1
209	2026-11-09 21:40:47.715113+07	test_writer	::1
210	2026-11-09 21:40:47.861708+07	postgres	::1
211	2026-11-09 21:46:19.906469+07	postgres	::1
212	2026-11-09 21:46:20.067577+07	postgres	::1
213	2026-11-09 21:47:48.233798+07	test_writer	::1
214	2026-11-09 21:47:48.364376+07	postgres	::1
215	2026-11-09 21:51:51.282294+07	postgres	::1
216	2026-11-09 21:51:51.402992+07	postgres	::1
217	2026-11-09 21:57:16.304994+07	test_writer	::1
218	2026-11-09 21:57:16.454383+07	postgres	::1
219	2026-11-09 21:59:34.016202+07	postgres	::1
220	2026-11-09 21:59:34.189444+07	postgres	::1
221	2026-11-09 22:02:22.32132+07	test_writer	::1
222	2026-11-09 22:02:22.441415+07	postgres	::1
223	2026-11-09 22:06:38.653027+07	postgres	::1
224	2026-11-09 22:06:38.796097+07	postgres	::1
225	2026-11-10 00:09:25.926465+07	postgres	::1
226	2026-11-10 00:09:30.483677+07	postgres	::1
227	2026-11-10 00:09:30.495253+07	postgres	::1
228	2026-11-10 01:13:25.724972+07	test_writer	::1
229	2026-11-10 01:13:25.948615+07	postgres	::1
230	2026-11-10 01:22:01.52739+07	test_reader	::1
231	2026-11-10 01:22:01.735407+07	postgres	::1
232	2026-11-10 01:27:41.754374+07	test_writer	::1
233	2026-11-10 01:27:41.843972+07	postgres	::1
234	2026-11-10 01:47:52.289246+07	test_auditor	::1
235	2026-11-10 01:47:52.384212+07	postgres	::1
236	2026-11-15 16:19:03.227384+07	postgres	::1
237	2026-11-15 16:19:07.753005+07	postgres	::1
238	2026-11-15 16:19:07.755288+07	postgres	::1
239	2026-11-15 16:19:15.401452+07	postgres	::1
240	2026-11-15 16:19:19.843284+07	postgres	::1
241	2026-11-15 16:27:38.274391+07	test_writer	::1
242	2026-11-15 16:27:38.385713+07	postgres	::1
243	2026-11-15 16:41:06.588391+07	postgres	::1
244	2026-11-15 16:41:06.701282+07	postgres	::1
245	2026-11-15 16:51:05.692238+07	test_writer	::1
246	2026-11-15 16:51:05.835555+07	postgres	::1
247	2026-11-15 16:51:12.294682+07	postgres	::1
248	2026-11-15 16:51:12.444019+07	postgres	::1
249	2026-11-15 16:59:18.345174+07	test_writer	::1
250	2026-11-15 16:59:18.564849+07	postgres	::1
251	2026-11-15 17:06:01.794635+07	test_auditor	::1
252	2026-11-15 17:06:01.909449+07	postgres	::1
253	2026-11-15 17:52:56.117516+07	postgres	::1
254	2026-11-15 17:52:56.345007+07	postgres	::1
255	2026-11-15 18:25:05.342926+07	test_writer	::1
256	2026-11-15 18:25:05.466746+07	postgres	::1
257	2026-11-15 18:27:49.968085+07	postgres	::1
258	2026-11-15 18:27:50.072976+07	postgres	::1
259	2026-11-15 18:31:25.324261+07	test_writer	::1
260	2026-11-15 18:31:25.633316+07	postgres	::1
261	2026-11-15 18:39:17.093171+07	postgres	::1
262	2026-11-15 18:39:17.359845+07	postgres	::1
263	2026-11-15 23:00:09.084955+07	postgres	::1
264	2026-11-15 23:25:49.817887+07	test_writer	::1
265	2026-11-15 23:41:13.232676+07	postgres	::1
266	2026-11-15 23:41:13.309289+07	postgres	::1
267	2026-11-15 23:44:44.698335+07	test_writer	::1
268	2026-11-15 23:44:44.766936+07	postgres	::1
269	2026-11-15 23:50:01.536068+07	postgres	::1
270	2026-11-15 23:50:01.614213+07	postgres	::1
271	2026-11-15 23:57:05.079115+07	test_writer	::1
272	2026-11-15 23:57:05.153012+07	postgres	::1
273	2026-11-15 23:58:53.000272+07	postgres	::1
274	2026-11-15 23:58:53.182654+07	postgres	::1
275	2026-11-16 00:11:54.241312+07	test_writer	::1
276	2026-11-16 00:11:54.336727+07	postgres	::1
277	2026-11-16 00:12:07.560534+07	test_reader	::1
278	2026-11-16 00:12:07.637317+07	postgres	::1
279	2026-11-16 00:17:46.716393+07	postgres	::1
280	2026-11-16 00:17:46.903948+07	postgres	::1
281	2026-11-16 00:21:30.48+07	test_reader	::1
282	2026-11-16 00:21:30.563839+07	postgres	::1
283	2026-11-16 00:26:04.484869+07	postgres	::1
284	2026-11-16 00:26:04.553524+07	postgres	::1
285	2026-11-16 00:27:34.421293+07	test_reader	::1
286	2026-11-16 00:27:34.617508+07	postgres	::1
287	2026-11-16 00:29:30.240654+07	postgres	::1
288	2026-11-16 00:29:30.309492+07	postgres	::1
289	2026-11-16 00:36:48.681932+07	test_reader	::1
290	2026-11-16 00:36:48.862489+07	postgres	::1
291	2026-11-16 00:43:47.658006+07	postgres	::1
292	2026-11-16 00:43:47.727184+07	postgres	::1
293	2026-11-21 07:21:11.399718+07	postgres	::1
294	2026-11-21 07:21:13.786641+07	postgres	::1
295	2026-11-21 07:21:13.790775+07	postgres	::1
296	2026-12-02 00:20:47.034022+07	postgres	::1
297	2026-12-02 00:20:52.320579+07	postgres	::1
298	2026-12-02 00:20:52.326298+07	postgres	::1
299	2026-12-02 00:20:58.409538+07	postgres	::1
300	2026-12-02 00:21:09.938758+07	postgres	::1
301	2026-12-02 00:33:14.925732+07	test_writer	::1
302	2026-12-02 00:33:15.042201+07	postgres	::1
303	2026-12-02 00:37:27.796206+07	postgres	::1
304	2026-12-02 00:37:27.936146+07	postgres	::1
305	2026-12-02 00:38:45.886582+07	test_writer	::1
306	2026-12-02 00:38:45.994822+07	postgres	::1
307	2026-12-02 00:41:16.669531+07	postgres	::1
308	2026-12-02 00:41:16.822317+07	postgres	::1
309	2026-12-02 00:41:41.391999+07	test_writer	::1
310	2026-12-02 00:41:41.506276+07	postgres	::1
311	2026-12-02 00:48:52.631348+07	postgres	::1
312	2026-12-02 00:48:52.74874+07	postgres	::1
313	2026-12-02 01:52:27.534336+07	postgres	::1
314	2026-12-02 02:02:22.25512+07	postgres	::1
315	2026-12-02 02:18:47.041797+07	postgres	::1
316	2026-12-02 02:23:37.842223+07	postgres	::1
317	2026-12-02 02:31:36.183115+07	postgres	::1
318	2026-12-02 10:51:56.968553+07	postgres	::1
319	2026-12-02 10:52:01.18229+07	postgres	::1
320	2026-12-02 10:52:11.461249+07	postgres	::1
321	2026-12-02 10:52:11.543867+07	postgres	::1
322	2026-12-02 10:53:10.522686+07	postgres	::1
323	2026-12-02 10:55:08.089536+07	postgres	::1
324	2026-12-02 10:58:25.089837+07	postgres	::1
325	2026-12-02 11:58:47.095044+07	postgres	127.0.0.1
\.


--
-- TOC entry 5457 (class 0 OID 19732)
-- Dependencies: 267
-- Data for Name: row_change_log; Type: TABLE DATA; Schema: audit; Owner: postgres
--

COPY audit.row_change_log (change_id, changed_at, username, table_schema, table_name, operation, row_id, old_data, new_data) FROM stdin;
1	2026-11-15 18:25:09.08465+07	test_writer	app	grades	UPDATE	11	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}
2	2026-11-15 18:31:28.793537+07	test_writer	app	grades	UPDATE	11	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}
3	2026-11-15 18:34:38.342724+07	test_writer	app	grades	DELETE	32	{"comment": "***", "grade_id": 32, "graded_at": "2026-11-15T18:34:38.342724", "grade_type": "current", "segment_id": 2, "grade_value": 5, "enrollment_id": 10}	\N
5	2026-11-15 23:38:10.952883+07	test_writer	app	grades	UPDATE	11	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}
6	2026-11-15 23:44:48.143707+07	test_writer	app	grades	UPDATE	11	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}	{"comment": "***", "grade_id": 11, "graded_at": "2026-09-16T14:30:00", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 12}
10	2026-12-02 00:41:52.158094+07	test_writer	app	grades	DELETE	33	{"comment": "***", "grade_id": 33, "graded_at": "2026-12-02T00:41:18.455592", "grade_type": "current", "segment_id": 2, "grade_value": 5, "enrollment_id": 10}	\N
11	2026-12-02 00:57:23.602421+07	postgres	app	grades	DELETE	34	{"comment": "***", "grade_id": 34, "graded_at": "2026-12-02T00:41:18.455592", "grade_type": "current", "segment_id": 2, "grade_value": 4, "enrollment_id": 10}	\N
\.


--
-- TOC entry 5458 (class 0 OID 19753)
-- Dependencies: 268
-- Data for Name: row_change_log_archive; Type: TABLE DATA; Schema: audit; Owner: postgres
--

COPY audit.row_change_log_archive (change_id, changed_at, username, table_schema, table_name, operation, row_id, old_data, new_data, archived_at) FROM stdin;
\.


--
-- TOC entry 5460 (class 0 OID 19774)
-- Dependencies: 270
-- Data for Name: temp_access_log; Type: TABLE DATA; Schema: audit; Owner: postgres
--

COPY audit.temp_access_log (request_id, request_time, caller_role, operation, expires_at, caller_login, backend_pid, backend_start) FROM stdin;
3	2026-12-02 00:41:52.160481+07	app_writer	delete_grade	2026-12-02 00:42:52.160481+07	test_writer	6164	2026-12-02 00:41:41.363623+07
\.


--
-- TOC entry 5421 (class 0 OID 19153)
-- Dependencies: 229
-- Data for Name: academic_groups; Type: TABLE DATA; Schema: ref; Owner: app_owner
--

COPY ref.academic_groups (group_id, group_code, program_id, admission_year) FROM stdin;
1	ИБ-421	1	2023
2	ИБ-422	1	2023
3	ИБ-431	1	2024
4	ИБ-441	1	2025
5	ИВТ-421	2	2023
6	ИВТ-431	2	2024
7	ПИ-421	3	2023
8	ПИ-431	3	2024
9	ТКС-421	4	2023
10	БИ-421	5	2023
\.


--
-- TOC entry 5417 (class 0 OID 19120)
-- Dependencies: 225
-- Data for Name: departments; Type: TABLE DATA; Schema: ref; Owner: app_owner
--

COPY ref.departments (department_id, department_code, department_name) FROM stdin;
1	ИБ	Кафедра информационной безопасности
2	ВТ	Кафедра вычислительной техники
3	ПИ	Кафедра программной инженерии
4	ТКС	Кафедра телекоммуникационных систем
5	ЭУС	Кафедра экономики и управления системами
\.


--
-- TOC entry 5423 (class 0 OID 19172)
-- Dependencies: 231
-- Data for Name: disciplines; Type: TABLE DATA; Schema: ref; Owner: app_owner
--

COPY ref.disciplines (discipline_id, discipline_code, discipline_name, department_id, total_hours, credits) FROM stdin;
1	БСБД	Безопасность систем баз данных	1	72	2.0
2	КМЗИ	Криптографические методы защиты информации	1	108	3.0
3	ОПОИБ	Организационное и правовое обеспечение информационной безопасности	1	72	2.0
4	ОС	Операционные системы	2	108	3.0
5	БД	Базы данных	2	108	3.0
6	МК	Микроконтроллеры	2	72	2.0
7	ППО	Проектирование программного обеспечения	3	108	3.0
8	АИСД	Алгоритмы и структуры данных	3	108	3.0
9	КС	Компьютерные сети	4	108	3.0
10	ТООС	Теоретические основы обработки сигналов	4	108	3.0
11	МЕТР	Метрология и технические измерения	4	72	2.0
12	ЭИС	Экономика информационных систем	5	72	2.0
\.


--
-- TOC entry 5419 (class 0 OID 19133)
-- Dependencies: 227
-- Data for Name: education_programs; Type: TABLE DATA; Schema: ref; Owner: app_owner
--

COPY ref.education_programs (program_id, program_code, program_name, department_id, education_level) FROM stdin;
1	10.05.03	Информационная безопасность автоматизированных систем	1	specialist
2	09.03.01	Информатика и вычислительная техника	2	bachelor
3	09.03.04	Программная инженерия	3	bachelor
4	11.03.02	Инфокоммуникационные технологии и системы связи	4	bachelor
5	38.03.05	Бизнес-информатика	5	bachelor
6	09.04.01	Информатика и вычислительная техника	2	master
\.


--
-- TOC entry 5452 (class 0 OID 19539)
-- Dependencies: 260
-- Data for Name: segment; Type: TABLE DATA; Schema: ref; Owner: app_owner
--

COPY ref.segment (segment_id, segment_code, segment_name, department_id) FROM stdin;
1	ИБ	Кафедра информационной безопасности	1
2	ВТ	Кафедра вычислительной техники	2
3	ПИ	Кафедра программной инженерии	3
4	ТКС	Кафедра телекоммуникационных систем	4
5	ЭУС	Кафедра экономики и управления системами	5
\.


--
-- TOC entry 5455 (class 0 OID 19663)
-- Dependencies: 263
-- Data for Name: segment_access; Type: TABLE DATA; Schema: ref; Owner: app_owner
--

COPY ref.segment_access (actor_id, segment_id) FROM stdin;
1	1
2	1
3	1
4	2
\.


--
-- TOC entry 5454 (class 0 OID 19647)
-- Dependencies: 262
-- Data for Name: segment_actors; Type: TABLE DATA; Schema: ref; Owner: app_owner
--

COPY ref.segment_actors (actor_id, login_role, person_id) FROM stdin;
1	student_sokolov	1
2	teacher_zakharov	11
3	test_reader	\N
4	test_writer	\N
\.


--
-- TOC entry 5425 (class 0 OID 19194)
-- Dependencies: 233
-- Data for Name: semesters; Type: TABLE DATA; Schema: ref; Owner: app_owner
--

COPY ref.semesters (semester_id, academic_year, semester_number, start_date, end_date) FROM stdin;
1	2025/2026	1	2025-09-01	2026-01-25
2	2025/2026	2	2026-02-09	2026-06-30
3	2026/2027	1	2026-09-01	2027-01-25
4	2026/2027	2	2027-02-08	2027-06-30
\.


--
-- TOC entry 5444 (class 0 OID 19479)
-- Dependencies: 252
-- Data for Name: ddl_test; Type: TABLE DATA; Schema: stg; Owner: app_owner
--

COPY stg.ddl_test (test_id, note) FROM stdin;
\.


--
-- TOC entry 5448 (class 0 OID 19510)
-- Dependencies: 256
-- Data for Name: semester_check_test; Type: TABLE DATA; Schema: stg; Owner: postgres
--

COPY stg.semester_check_test (test_id, semester_number, start_date, end_date) FROM stdin;
1	1	2026-09-01	2027-01-20
2	2	2026-09-01	2027-01-20
3	1	2026-09-01	2027-01-20
4	2	2026-09-01	2027-01-20
5	1	2026-09-01	2027-01-20
6	2	2026-09-01	2027-01-20
7	1	2026-09-01	2027-01-20
8	2	2026-09-01	2027-01-20
9	1	2026-09-01	2027-01-20
10	2	2026-09-01	2027-01-20
11	1	2026-09-01	2027-01-20
12	2	2026-09-01	2027-01-20
13	1	2026-09-01	2027-01-20
14	2	2026-09-01	2027-01-20
15	1	2026-09-01	2027-01-20
16	2	2026-09-01	2027-01-20
17	1	2026-09-01	2027-01-20
18	2	2026-09-01	2027-01-20
19	1	2026-09-01	2027-01-20
20	2	2026-09-01	2027-01-20
21	1	2026-09-01	2027-01-20
22	2	2026-09-01	2027-01-20
23	1	2026-09-01	2027-01-20
24	2	2026-09-01	2027-01-20
25	1	2026-09-01	2027-01-20
26	2	2026-09-01	2027-01-20
27	1	2026-09-01	2027-01-20
28	2	2026-09-01	2027-01-20
29	1	2026-09-01	2027-01-20
30	2	2026-09-01	2027-01-20
31	1	2026-09-01	2027-01-20
32	2	2026-09-01	2027-01-20
33	1	2026-09-01	2027-01-20
34	2	2026-09-01	2027-01-20
35	1	2026-09-01	2027-01-20
36	2	2026-09-01	2027-01-20
37	1	2026-09-01	2027-01-20
38	2	2026-09-01	2027-01-20
39	1	2026-09-01	2027-01-20
40	2	2026-09-01	2027-01-20
41	1	2026-09-01	2027-01-20
42	2	2026-09-01	2027-01-20
43	1	2026-09-01	2027-01-20
44	2	2026-09-01	2027-01-20
45	1	2026-09-01	2027-01-20
46	2	2026-09-01	2027-01-20
47	1	2026-09-01	2027-01-20
48	2	2026-09-01	2027-01-20
49	1	2026-09-01	2027-01-20
50	2	2026-09-01	2027-01-20
51	1	2026-09-01	2027-01-20
52	2	2026-09-01	2027-01-20
53	1	2026-09-01	2027-01-20
54	2	2026-09-01	2027-01-20
55	1	2026-09-01	2027-01-20
56	2	2026-09-01	2027-01-20
57	1	2026-09-01	2027-01-20
58	2	2026-09-01	2027-01-20
59	1	2026-09-01	2027-01-20
60	2	2026-09-01	2027-01-20
61	1	2026-09-01	2027-01-20
62	2	2026-09-01	2027-01-20
63	1	2026-09-01	2027-01-20
64	2	2026-09-01	2027-01-20
65	1	2026-09-01	2027-01-20
66	2	2026-09-01	2027-01-20
67	1	2026-09-01	2027-01-20
68	2	2026-09-01	2027-01-20
69	1	2026-09-01	2027-01-20
70	2	2026-09-01	2027-01-20
71	1	2026-09-01	2027-01-20
72	2	2026-09-01	2027-01-20
73	1	2026-09-01	2027-01-20
74	2	2026-09-01	2027-01-20
75	1	2026-09-01	2027-01-20
76	2	2026-09-01	2027-01-20
77	1	2026-09-01	2027-01-20
78	2	2026-09-01	2027-01-20
79	1	2026-09-01	2027-01-20
80	2	2026-09-01	2027-01-20
81	1	2026-09-01	2027-01-20
82	2	2026-09-01	2027-01-20
83	1	2026-09-01	2027-01-20
84	2	2026-09-01	2027-01-20
85	1	2026-09-01	2027-01-20
86	2	2026-09-01	2027-01-20
87	1	2026-09-01	2027-01-20
88	2	2026-09-01	2027-01-20
89	1	2026-09-01	2027-01-20
90	2	2026-09-01	2027-01-20
91	1	2026-09-01	2027-01-20
92	2	2026-09-01	2027-01-20
93	1	2026-09-01	2027-01-20
94	2	2026-09-01	2027-01-20
95	1	2026-09-01	2027-01-20
96	2	2026-09-01	2027-01-20
97	1	2026-09-01	2027-01-20
98	2	2026-09-01	2027-01-20
99	1	2026-09-01	2027-01-20
100	2	2026-09-01	2027-01-20
101	1	2026-09-01	2027-01-20
102	2	2026-09-01	2027-01-20
103	1	2026-09-01	2027-01-20
104	2	2026-09-01	2027-01-20
105	1	2026-09-01	2027-01-20
106	2	2026-09-01	2027-01-20
107	1	2026-09-01	2027-01-20
108	2	2026-09-01	2027-01-20
109	1	2026-09-01	2027-01-20
110	2	2026-09-01	2027-01-20
111	1	2026-09-01	2027-01-20
112	2	2026-09-01	2027-01-20
113	1	2026-09-01	2027-01-20
114	2	2026-09-01	2027-01-20
115	1	2026-09-01	2027-01-20
116	2	2026-09-01	2027-01-20
117	1	2026-09-01	2027-01-20
118	2	2026-09-01	2027-01-20
119	1	2026-09-01	2027-01-20
120	2	2026-09-01	2027-01-20
121	1	2026-09-01	2027-01-20
122	2	2026-09-01	2027-01-20
123	1	2026-09-01	2027-01-20
124	2	2026-09-01	2027-01-20
125	1	2026-09-01	2027-01-20
126	2	2026-09-01	2027-01-20
127	1	2026-09-01	2027-01-20
128	2	2026-09-01	2027-01-20
129	1	2026-09-01	2027-01-20
130	2	2026-09-01	2027-01-20
131	1	2026-09-01	2027-01-20
132	2	2026-09-01	2027-01-20
133	1	2026-09-01	2027-01-20
134	2	2026-09-01	2027-01-20
135	1	2026-09-01	2027-01-20
136	2	2026-09-01	2027-01-20
137	1	2026-09-01	2027-01-20
138	2	2026-09-01	2027-01-20
139	1	2026-09-01	2027-01-20
140	2	2026-09-01	2027-01-20
141	1	2026-09-01	2027-01-20
142	2	2026-09-01	2027-01-20
143	1	2026-09-01	2027-01-20
144	2	2026-09-01	2027-01-20
145	1	2026-09-01	2027-01-20
146	2	2026-09-01	2027-01-20
147	1	2026-09-01	2027-01-20
148	2	2026-09-01	2027-01-20
149	1	2026-09-01	2027-01-20
150	2	2026-09-01	2027-01-20
151	1	2026-09-01	2027-01-20
152	2	2026-09-01	2027-01-20
153	1	2026-09-01	2027-01-20
154	2	2026-09-01	2027-01-20
155	1	2026-09-01	2027-01-20
156	2	2026-09-01	2027-01-20
157	1	2026-09-01	2027-01-20
158	2	2026-09-01	2027-01-20
159	1	2026-09-01	2027-01-20
160	2	2026-09-01	2027-01-20
161	1	2026-09-01	2027-01-20
162	2	2026-09-01	2027-01-20
163	1	2026-09-01	2027-01-20
164	2	2026-09-01	2027-01-20
165	1	2026-09-01	2027-01-20
166	2	2026-09-01	2027-01-20
167	1	2026-09-01	2027-01-20
168	2	2026-09-01	2027-01-20
169	1	2026-09-01	2027-01-20
170	2	2026-09-01	2027-01-20
171	1	2026-09-01	2027-01-20
172	2	2026-09-01	2027-01-20
173	1	2026-09-01	2027-01-20
174	2	2026-09-01	2027-01-20
175	1	2026-09-01	2027-01-20
176	2	2026-09-01	2027-01-20
177	1	2026-09-01	2027-01-20
178	2	2026-09-01	2027-01-20
179	1	2026-09-01	2027-01-20
180	2	2026-09-01	2027-01-20
181	1	2026-09-01	2027-01-20
182	2	2026-09-01	2027-01-20
183	1	2026-09-01	2027-01-20
184	2	2026-09-01	2027-01-20
185	1	2026-09-01	2027-01-20
186	2	2026-09-01	2027-01-20
187	1	2026-09-01	2027-01-20
188	2	2026-09-01	2027-01-20
189	1	2026-09-01	2027-01-20
190	2	2026-09-01	2027-01-20
191	1	2026-09-01	2027-01-20
192	2	2026-09-01	2027-01-20
193	1	2026-09-01	2027-01-20
194	2	2026-09-01	2027-01-20
195	1	2026-09-01	2027-01-20
196	2	2026-09-01	2027-01-20
197	1	2026-09-01	2027-01-20
198	2	2026-09-01	2027-01-20
199	1	2026-09-01	2027-01-20
200	2	2026-09-01	2027-01-20
201	1	2026-09-01	2027-01-20
202	2	2026-09-01	2027-01-20
203	1	2026-09-01	2027-01-20
204	2	2026-09-01	2027-01-20
205	1	2026-09-01	2027-01-20
206	2	2026-09-01	2027-01-20
207	1	2026-09-01	2027-01-20
208	2	2026-09-01	2027-01-20
209	1	2026-09-01	2027-01-20
210	2	2026-09-01	2027-01-20
211	1	2026-09-01	2027-01-20
212	2	2026-09-01	2027-01-20
213	1	2026-09-01	2027-01-20
214	2	2026-09-01	2027-01-20
215	1	2026-09-01	2027-01-20
216	2	2026-09-01	2027-01-20
217	1	2026-09-01	2027-01-20
218	2	2026-09-01	2027-01-20
219	1	2026-09-01	2027-01-20
220	2	2026-09-01	2027-01-20
221	1	2026-09-01	2027-01-20
222	2	2026-09-01	2027-01-20
223	1	2026-09-01	2027-01-20
224	2	2026-09-01	2027-01-20
225	1	2026-09-01	2027-01-20
226	2	2026-09-01	2027-01-20
227	1	2026-09-01	2027-01-20
228	2	2026-09-01	2027-01-20
229	1	2026-09-01	2027-01-20
230	2	2026-09-01	2027-01-20
231	1	2026-09-01	2027-01-20
232	2	2026-09-01	2027-01-20
233	1	2026-09-01	2027-01-20
234	2	2026-09-01	2027-01-20
235	1	2026-09-01	2027-01-20
236	2	2026-09-01	2027-01-20
237	1	2026-09-01	2027-01-20
238	2	2026-09-01	2027-01-20
239	1	2026-09-01	2027-01-20
240	2	2026-09-01	2027-01-20
241	1	2026-09-01	2027-01-20
242	2	2026-09-01	2027-01-20
243	1	2026-09-01	2027-01-20
244	2	2026-09-01	2027-01-20
245	1	2026-09-01	2027-01-20
246	2	2026-09-01	2027-01-20
247	1	2026-09-01	2027-01-20
248	2	2026-09-01	2027-01-20
249	1	2026-09-01	2027-01-20
250	2	2026-09-01	2027-01-20
251	1	2026-09-01	2027-01-20
252	2	2026-09-01	2027-01-20
253	1	2026-09-01	2027-01-20
254	2	2026-09-01	2027-01-20
255	1	2026-09-01	2027-01-20
256	2	2026-09-01	2027-01-20
257	1	2026-09-01	2027-01-20
258	2	2026-09-01	2027-01-20
259	1	2026-09-01	2027-01-20
260	2	2026-09-01	2027-01-20
261	1	2026-09-01	2027-01-20
262	2	2026-09-01	2027-01-20
263	1	2026-09-01	2027-01-20
264	2	2026-09-01	2027-01-20
265	1	2026-09-01	2027-01-20
266	2	2026-09-01	2027-01-20
267	1	2026-09-01	2027-01-20
268	2	2026-09-01	2027-01-20
269	1	2026-09-01	2027-01-20
270	2	2026-09-01	2027-01-20
271	1	2026-09-01	2027-01-20
272	2	2026-09-01	2027-01-20
273	1	2026-09-01	2027-01-20
274	2	2026-09-01	2027-01-20
275	1	2026-09-01	2027-01-20
276	2	2026-09-01	2027-01-20
277	1	2026-09-01	2027-01-20
278	2	2026-09-01	2027-01-20
279	1	2026-09-01	2027-01-20
280	2	2026-09-01	2027-01-20
281	1	2026-09-01	2027-01-20
282	2	2026-09-01	2027-01-20
283	1	2026-09-01	2027-01-20
284	2	2026-09-01	2027-01-20
285	1	2026-09-01	2027-01-20
286	2	2026-09-01	2027-01-20
287	1	2026-09-01	2027-01-20
288	2	2026-09-01	2027-01-20
289	1	2026-09-01	2027-01-20
290	2	2026-09-01	2027-01-20
291	1	2026-09-01	2027-01-20
292	2	2026-09-01	2027-01-20
293	1	2026-09-01	2027-01-20
294	2	2026-09-01	2027-01-20
295	1	2026-09-01	2027-01-20
296	2	2026-09-01	2027-01-20
297	1	2026-09-01	2027-01-20
298	2	2026-09-01	2027-01-20
299	1	2026-09-01	2027-01-20
300	2	2026-09-01	2027-01-20
301	1	2026-09-01	2027-01-20
302	2	2026-09-01	2027-01-20
303	1	2026-09-01	2027-01-20
304	2	2026-09-01	2027-01-20
305	1	2026-09-01	2027-01-20
306	2	2026-09-01	2027-01-20
307	1	2026-09-01	2027-01-20
308	2	2026-09-01	2027-01-20
309	1	2026-09-01	2027-01-20
310	2	2026-09-01	2027-01-20
311	1	2026-09-01	2027-01-20
312	2	2026-09-01	2027-01-20
313	1	2026-09-01	2027-01-20
314	2	2026-09-01	2027-01-20
315	1	2026-09-01	2027-01-20
316	2	2026-09-01	2027-01-20
317	1	2026-09-01	2027-01-20
318	2	2026-09-01	2027-01-20
319	1	2026-09-01	2027-01-20
320	2	2026-09-01	2027-01-20
321	1	2026-09-01	2027-01-20
322	2	2026-09-01	2027-01-20
323	1	2026-09-01	2027-01-20
324	2	2026-09-01	2027-01-20
325	1	2026-09-01	2027-01-20
326	2	2026-09-01	2027-01-20
327	1	2026-09-01	2027-01-20
328	2	2026-09-01	2027-01-20
329	1	2026-09-01	2027-01-20
330	2	2026-09-01	2027-01-20
331	1	2026-09-01	2027-01-20
332	2	2026-09-01	2027-01-20
333	1	2026-09-01	2027-01-20
334	2	2026-09-01	2027-01-20
335	1	2026-09-01	2027-01-20
336	2	2026-09-01	2027-01-20
337	1	2026-09-01	2027-01-20
338	2	2026-09-01	2027-01-20
339	1	2026-09-01	2027-01-20
340	2	2026-09-01	2027-01-20
341	1	2026-09-01	2027-01-20
342	2	2026-09-01	2027-01-20
343	1	2026-09-01	2027-01-20
344	2	2026-09-01	2027-01-20
345	1	2026-09-01	2027-01-20
346	2	2026-09-01	2027-01-20
347	1	2026-09-01	2027-01-20
348	2	2026-09-01	2027-01-20
349	1	2026-09-01	2027-01-20
350	2	2026-09-01	2027-01-20
351	1	2026-09-01	2027-01-20
352	2	2026-09-01	2027-01-20
353	1	2026-09-01	2027-01-20
354	2	2026-09-01	2027-01-20
355	1	2026-09-01	2027-01-20
356	2	2026-09-01	2027-01-20
357	1	2026-09-01	2027-01-20
358	2	2026-09-01	2027-01-20
359	1	2026-09-01	2027-01-20
360	2	2026-09-01	2027-01-20
361	1	2026-09-01	2027-01-20
362	2	2026-09-01	2027-01-20
363	1	2026-09-01	2027-01-20
364	2	2026-09-01	2027-01-20
365	1	2026-09-01	2027-01-20
366	2	2026-09-01	2027-01-20
367	1	2026-09-01	2027-01-20
368	2	2026-09-01	2027-01-20
369	1	2026-09-01	2027-01-20
370	2	2026-09-01	2027-01-20
371	1	2026-09-01	2027-01-20
372	2	2026-09-01	2027-01-20
373	1	2026-09-01	2027-01-20
374	2	2026-09-01	2027-01-20
375	1	2026-09-01	2027-01-20
376	2	2026-09-01	2027-01-20
377	1	2026-09-01	2027-01-20
378	2	2026-09-01	2027-01-20
379	1	2026-09-01	2027-01-20
380	2	2026-09-01	2027-01-20
381	1	2026-09-01	2027-01-20
382	2	2026-09-01	2027-01-20
383	1	2026-09-01	2027-01-20
384	2	2026-09-01	2027-01-20
385	1	2026-09-01	2027-01-20
386	2	2026-09-01	2027-01-20
387	1	2026-09-01	2027-01-20
388	2	2026-09-01	2027-01-20
389	1	2026-09-01	2027-01-20
390	2	2026-09-01	2027-01-20
391	1	2026-09-01	2027-01-20
392	2	2026-09-01	2027-01-20
393	1	2026-09-01	2027-01-20
394	2	2026-09-01	2027-01-20
395	1	2026-09-01	2027-01-20
396	2	2026-09-01	2027-01-20
397	1	2026-09-01	2027-01-20
398	2	2026-09-01	2027-01-20
399	1	2026-09-01	2027-01-20
400	2	2026-09-01	2027-01-20
401	1	2026-09-01	2027-01-20
402	2	2026-09-01	2027-01-20
403	1	2026-09-01	2027-01-20
404	2	2026-09-01	2027-01-20
405	1	2026-09-01	2027-01-20
406	2	2026-09-01	2027-01-20
407	1	2026-09-01	2027-01-20
408	2	2026-09-01	2027-01-20
409	1	2026-09-01	2027-01-20
410	2	2026-09-01	2027-01-20
411	1	2026-09-01	2027-01-20
412	2	2026-09-01	2027-01-20
413	1	2026-09-01	2027-01-20
414	2	2026-09-01	2027-01-20
415	1	2026-09-01	2027-01-20
416	2	2026-09-01	2027-01-20
417	1	2026-09-01	2027-01-20
418	2	2026-09-01	2027-01-20
419	1	2026-09-01	2027-01-20
420	2	2026-09-01	2027-01-20
421	1	2026-09-01	2027-01-20
422	2	2026-09-01	2027-01-20
423	1	2026-09-01	2027-01-20
424	2	2026-09-01	2027-01-20
425	1	2026-09-01	2027-01-20
426	2	2026-09-01	2027-01-20
427	1	2026-09-01	2027-01-20
428	2	2026-09-01	2027-01-20
429	1	2026-09-01	2027-01-20
430	2	2026-09-01	2027-01-20
431	1	2026-09-01	2027-01-20
432	2	2026-09-01	2027-01-20
433	1	2026-09-01	2027-01-20
434	2	2026-09-01	2027-01-20
435	1	2026-09-01	2027-01-20
436	2	2026-09-01	2027-01-20
437	1	2026-09-01	2027-01-20
438	2	2026-09-01	2027-01-20
439	1	2026-09-01	2027-01-20
440	2	2026-09-01	2027-01-20
441	1	2026-09-01	2027-01-20
442	2	2026-09-01	2027-01-20
443	1	2026-09-01	2027-01-20
444	2	2026-09-01	2027-01-20
445	1	2026-09-01	2027-01-20
446	2	2026-09-01	2027-01-20
447	1	2026-09-01	2027-01-20
448	2	2026-09-01	2027-01-20
449	1	2026-09-01	2027-01-20
450	2	2026-09-01	2027-01-20
451	1	2026-09-01	2027-01-20
452	2	2026-09-01	2027-01-20
453	1	2026-09-01	2027-01-20
454	2	2026-09-01	2027-01-20
455	1	2026-09-01	2027-01-20
456	2	2026-09-01	2027-01-20
457	1	2026-09-01	2027-01-20
458	2	2026-09-01	2027-01-20
459	1	2026-09-01	2027-01-20
460	2	2026-09-01	2027-01-20
461	1	2026-09-01	2027-01-20
462	2	2026-09-01	2027-01-20
463	1	2026-09-01	2027-01-20
464	2	2026-09-01	2027-01-20
465	1	2026-09-01	2027-01-20
466	2	2026-09-01	2027-01-20
467	1	2026-09-01	2027-01-20
468	2	2026-09-01	2027-01-20
469	1	2026-09-01	2027-01-20
470	2	2026-09-01	2027-01-20
471	1	2026-09-01	2027-01-20
472	2	2026-09-01	2027-01-20
473	1	2026-09-01	2027-01-20
474	2	2026-09-01	2027-01-20
475	1	2026-09-01	2027-01-20
476	2	2026-09-01	2027-01-20
477	1	2026-09-01	2027-01-20
478	2	2026-09-01	2027-01-20
479	1	2026-09-01	2027-01-20
480	2	2026-09-01	2027-01-20
481	1	2026-09-01	2027-01-20
482	2	2026-09-01	2027-01-20
483	1	2026-09-01	2027-01-20
484	2	2026-09-01	2027-01-20
485	1	2026-09-01	2027-01-20
486	2	2026-09-01	2027-01-20
487	1	2026-09-01	2027-01-20
488	2	2026-09-01	2027-01-20
489	1	2026-09-01	2027-01-20
490	2	2026-09-01	2027-01-20
491	1	2026-09-01	2027-01-20
492	2	2026-09-01	2027-01-20
493	1	2026-09-01	2027-01-20
494	2	2026-09-01	2027-01-20
495	1	2026-09-01	2027-01-20
496	2	2026-09-01	2027-01-20
497	1	2026-09-01	2027-01-20
498	2	2026-09-01	2027-01-20
499	1	2026-09-01	2027-01-20
500	2	2026-09-01	2027-01-20
501	1	2026-09-01	2027-01-20
502	2	2026-09-01	2027-01-20
503	1	2026-09-01	2027-01-20
504	2	2026-09-01	2027-01-20
505	1	2026-09-01	2027-01-20
506	2	2026-09-01	2027-01-20
507	1	2026-09-01	2027-01-20
508	2	2026-09-01	2027-01-20
509	1	2026-09-01	2027-01-20
510	2	2026-09-01	2027-01-20
511	1	2026-09-01	2027-01-20
512	2	2026-09-01	2027-01-20
513	1	2026-09-01	2027-01-20
514	2	2026-09-01	2027-01-20
515	1	2026-09-01	2027-01-20
516	2	2026-09-01	2027-01-20
517	1	2026-09-01	2027-01-20
518	2	2026-09-01	2027-01-20
519	1	2026-09-01	2027-01-20
520	2	2026-09-01	2027-01-20
521	1	2026-09-01	2027-01-20
522	2	2026-09-01	2027-01-20
523	1	2026-09-01	2027-01-20
524	2	2026-09-01	2027-01-20
525	1	2026-09-01	2027-01-20
526	2	2026-09-01	2027-01-20
527	1	2026-09-01	2027-01-20
528	2	2026-09-01	2027-01-20
529	1	2026-09-01	2027-01-20
530	2	2026-09-01	2027-01-20
531	1	2026-09-01	2027-01-20
532	2	2026-09-01	2027-01-20
533	1	2026-09-01	2027-01-20
534	2	2026-09-01	2027-01-20
535	1	2026-09-01	2027-01-20
536	2	2026-09-01	2027-01-20
537	1	2026-09-01	2027-01-20
538	2	2026-09-01	2027-01-20
539	1	2026-09-01	2027-01-20
540	2	2026-09-01	2027-01-20
541	1	2026-09-01	2027-01-20
542	2	2026-09-01	2027-01-20
543	1	2026-09-01	2027-01-20
544	2	2026-09-01	2027-01-20
545	1	2026-09-01	2027-01-20
546	2	2026-09-01	2027-01-20
547	1	2026-09-01	2027-01-20
548	2	2026-09-01	2027-01-20
549	1	2026-09-01	2027-01-20
550	2	2026-09-01	2027-01-20
551	1	2026-09-01	2027-01-20
552	2	2026-09-01	2027-01-20
553	1	2026-09-01	2027-01-20
554	2	2026-09-01	2027-01-20
555	1	2026-09-01	2027-01-20
556	2	2026-09-01	2027-01-20
557	1	2026-09-01	2027-01-20
558	2	2026-09-01	2027-01-20
559	1	2026-09-01	2027-01-20
560	2	2026-09-01	2027-01-20
561	1	2026-09-01	2027-01-20
562	2	2026-09-01	2027-01-20
563	1	2026-09-01	2027-01-20
564	2	2026-09-01	2027-01-20
565	1	2026-09-01	2027-01-20
566	2	2026-09-01	2027-01-20
567	1	2026-09-01	2027-01-20
568	2	2026-09-01	2027-01-20
569	1	2026-09-01	2027-01-20
570	2	2026-09-01	2027-01-20
571	1	2026-09-01	2027-01-20
572	2	2026-09-01	2027-01-20
573	1	2026-09-01	2027-01-20
574	2	2026-09-01	2027-01-20
575	1	2026-09-01	2027-01-20
576	2	2026-09-01	2027-01-20
577	1	2026-09-01	2027-01-20
578	2	2026-09-01	2027-01-20
579	1	2026-09-01	2027-01-20
580	2	2026-09-01	2027-01-20
581	1	2026-09-01	2027-01-20
582	2	2026-09-01	2027-01-20
583	1	2026-09-01	2027-01-20
584	2	2026-09-01	2027-01-20
585	1	2026-09-01	2027-01-20
586	2	2026-09-01	2027-01-20
587	1	2026-09-01	2027-01-20
588	2	2026-09-01	2027-01-20
589	1	2026-09-01	2027-01-20
590	2	2026-09-01	2027-01-20
591	1	2026-09-01	2027-01-20
592	2	2026-09-01	2027-01-20
593	1	2026-09-01	2027-01-20
594	2	2026-09-01	2027-01-20
595	1	2026-09-01	2027-01-20
596	2	2026-09-01	2027-01-20
597	1	2026-09-01	2027-01-20
598	2	2026-09-01	2027-01-20
599	1	2026-09-01	2027-01-20
600	2	2026-09-01	2027-01-20
601	1	2026-09-01	2027-01-20
602	2	2026-09-01	2027-01-20
603	1	2026-09-01	2027-01-20
604	2	2026-09-01	2027-01-20
605	1	2026-09-01	2027-01-20
606	2	2026-09-01	2027-01-20
607	1	2026-09-01	2027-01-20
608	2	2026-09-01	2027-01-20
609	1	2026-09-01	2027-01-20
610	2	2026-09-01	2027-01-20
611	1	2026-09-01	2027-01-20
612	2	2026-09-01	2027-01-20
613	1	2026-09-01	2027-01-20
614	2	2026-09-01	2027-01-20
615	1	2026-09-01	2027-01-20
616	2	2026-09-01	2027-01-20
617	1	2026-09-01	2027-01-20
618	2	2026-09-01	2027-01-20
619	1	2026-09-01	2027-01-20
620	2	2026-09-01	2027-01-20
621	1	2026-09-01	2027-01-20
622	2	2026-09-01	2027-01-20
623	1	2026-09-01	2027-01-20
624	2	2026-09-01	2027-01-20
625	1	2026-09-01	2027-01-20
626	2	2026-09-01	2027-01-20
627	1	2026-09-01	2027-01-20
628	2	2026-09-01	2027-01-20
629	1	2026-09-01	2027-01-20
630	2	2026-09-01	2027-01-20
631	1	2026-09-01	2027-01-20
632	2	2026-09-01	2027-01-20
633	1	2026-09-01	2027-01-20
634	2	2026-09-01	2027-01-20
635	1	2026-09-01	2027-01-20
636	2	2026-09-01	2027-01-20
637	1	2026-09-01	2027-01-20
638	2	2026-09-01	2027-01-20
639	1	2026-09-01	2027-01-20
640	2	2026-09-01	2027-01-20
641	1	2026-09-01	2027-01-20
642	2	2026-09-01	2027-01-20
643	1	2026-09-01	2027-01-20
644	2	2026-09-01	2027-01-20
645	1	2026-09-01	2027-01-20
646	2	2026-09-01	2027-01-20
647	1	2026-09-01	2027-01-20
648	2	2026-09-01	2027-01-20
649	1	2026-09-01	2027-01-20
650	2	2026-09-01	2027-01-20
651	1	2026-09-01	2027-01-20
652	2	2026-09-01	2027-01-20
653	1	2026-09-01	2027-01-20
654	2	2026-09-01	2027-01-20
655	1	2026-09-01	2027-01-20
656	2	2026-09-01	2027-01-20
657	1	2026-09-01	2027-01-20
658	2	2026-09-01	2027-01-20
659	1	2026-09-01	2027-01-20
660	2	2026-09-01	2027-01-20
661	1	2026-09-01	2027-01-20
662	2	2026-09-01	2027-01-20
663	1	2026-09-01	2027-01-20
664	2	2026-09-01	2027-01-20
665	1	2026-09-01	2027-01-20
666	2	2026-09-01	2027-01-20
667	1	2026-09-01	2027-01-20
668	2	2026-09-01	2027-01-20
669	1	2026-09-01	2027-01-20
670	2	2026-09-01	2027-01-20
671	1	2026-09-01	2027-01-20
672	2	2026-09-01	2027-01-20
673	1	2026-09-01	2027-01-20
674	2	2026-09-01	2027-01-20
675	1	2026-09-01	2027-01-20
676	2	2026-09-01	2027-01-20
677	1	2026-09-01	2027-01-20
678	2	2026-09-01	2027-01-20
679	1	2026-09-01	2027-01-20
680	2	2026-09-01	2027-01-20
681	1	2026-09-01	2027-01-20
682	2	2026-09-01	2027-01-20
683	1	2026-09-01	2027-01-20
684	2	2026-09-01	2027-01-20
685	1	2026-09-01	2027-01-20
686	2	2026-09-01	2027-01-20
687	1	2026-09-01	2027-01-20
688	2	2026-09-01	2027-01-20
689	1	2026-09-01	2027-01-20
690	2	2026-09-01	2027-01-20
691	1	2026-09-01	2027-01-20
692	2	2026-09-01	2027-01-20
693	1	2026-09-01	2027-01-20
694	2	2026-09-01	2027-01-20
695	1	2026-09-01	2027-01-20
696	2	2026-09-01	2027-01-20
697	1	2026-09-01	2027-01-20
698	2	2026-09-01	2027-01-20
699	1	2026-09-01	2027-01-20
700	2	2026-09-01	2027-01-20
701	1	2026-09-01	2027-01-20
702	2	2026-09-01	2027-01-20
703	1	2026-09-01	2027-01-20
704	2	2026-09-01	2027-01-20
705	1	2026-09-01	2027-01-20
706	2	2026-09-01	2027-01-20
707	1	2026-09-01	2027-01-20
708	2	2026-09-01	2027-01-20
709	1	2026-09-01	2027-01-20
710	2	2026-09-01	2027-01-20
711	1	2026-09-01	2027-01-20
712	2	2026-09-01	2027-01-20
713	1	2026-09-01	2027-01-20
714	2	2026-09-01	2027-01-20
715	1	2026-09-01	2027-01-20
716	2	2026-09-01	2027-01-20
717	1	2026-09-01	2027-01-20
718	2	2026-09-01	2027-01-20
719	1	2026-09-01	2027-01-20
720	2	2026-09-01	2027-01-20
721	1	2026-09-01	2027-01-20
722	2	2026-09-01	2027-01-20
723	1	2026-09-01	2027-01-20
724	2	2026-09-01	2027-01-20
725	1	2026-09-01	2027-01-20
726	2	2026-09-01	2027-01-20
727	1	2026-09-01	2027-01-20
728	2	2026-09-01	2027-01-20
729	1	2026-09-01	2027-01-20
730	2	2026-09-01	2027-01-20
731	1	2026-09-01	2027-01-20
732	2	2026-09-01	2027-01-20
733	1	2026-09-01	2027-01-20
734	2	2026-09-01	2027-01-20
735	1	2026-09-01	2027-01-20
736	2	2026-09-01	2027-01-20
737	1	2026-09-01	2027-01-20
738	2	2026-09-01	2027-01-20
739	1	2026-09-01	2027-01-20
740	2	2026-09-01	2027-01-20
741	1	2026-09-01	2027-01-20
742	2	2026-09-01	2027-01-20
743	1	2026-09-01	2027-01-20
744	2	2026-09-01	2027-01-20
745	1	2026-09-01	2027-01-20
746	2	2026-09-01	2027-01-20
747	1	2026-09-01	2027-01-20
748	2	2026-09-01	2027-01-20
749	1	2026-09-01	2027-01-20
750	2	2026-09-01	2027-01-20
751	1	2026-09-01	2027-01-20
752	2	2026-09-01	2027-01-20
753	1	2026-09-01	2027-01-20
754	2	2026-09-01	2027-01-20
755	1	2026-09-01	2027-01-20
756	2	2026-09-01	2027-01-20
757	1	2026-09-01	2027-01-20
758	2	2026-09-01	2027-01-20
759	1	2026-09-01	2027-01-20
760	2	2026-09-01	2027-01-20
761	1	2026-09-01	2027-01-20
762	2	2026-09-01	2027-01-20
763	1	2026-09-01	2027-01-20
764	2	2026-09-01	2027-01-20
765	1	2026-09-01	2027-01-20
766	2	2026-09-01	2027-01-20
767	1	2026-09-01	2027-01-20
768	2	2026-09-01	2027-01-20
769	1	2026-09-01	2027-01-20
770	2	2026-09-01	2027-01-20
771	1	2026-09-01	2027-01-20
772	2	2026-09-01	2027-01-20
773	1	2026-09-01	2027-01-20
774	2	2026-09-01	2027-01-20
775	1	2026-09-01	2027-01-20
776	2	2026-09-01	2027-01-20
777	1	2026-09-01	2027-01-20
778	2	2026-09-01	2027-01-20
779	1	2026-09-01	2027-01-20
780	2	2026-09-01	2027-01-20
781	1	2026-09-01	2027-01-20
782	2	2026-09-01	2027-01-20
783	1	2026-09-01	2027-01-20
784	2	2026-09-01	2027-01-20
785	1	2026-09-01	2027-01-20
786	2	2026-09-01	2027-01-20
787	1	2026-09-01	2027-01-20
788	2	2026-09-01	2027-01-20
789	1	2026-09-01	2027-01-20
790	2	2026-09-01	2027-01-20
791	1	2026-09-01	2027-01-20
792	2	2026-09-01	2027-01-20
793	1	2026-09-01	2027-01-20
794	2	2026-09-01	2027-01-20
795	1	2026-09-01	2027-01-20
796	2	2026-09-01	2027-01-20
797	1	2026-09-01	2027-01-20
798	2	2026-09-01	2027-01-20
799	1	2026-09-01	2027-01-20
800	2	2026-09-01	2027-01-20
801	1	2026-09-01	2027-01-20
802	2	2026-09-01	2027-01-20
803	1	2026-09-01	2027-01-20
804	2	2026-09-01	2027-01-20
805	1	2026-09-01	2027-01-20
806	2	2026-09-01	2027-01-20
807	1	2026-09-01	2027-01-20
808	2	2026-09-01	2027-01-20
809	1	2026-09-01	2027-01-20
810	2	2026-09-01	2027-01-20
811	1	2026-09-01	2027-01-20
812	2	2026-09-01	2027-01-20
813	1	2026-09-01	2027-01-20
814	2	2026-09-01	2027-01-20
815	1	2026-09-01	2027-01-20
816	2	2026-09-01	2027-01-20
817	1	2026-09-01	2027-01-20
818	2	2026-09-01	2027-01-20
819	1	2026-09-01	2027-01-20
820	2	2026-09-01	2027-01-20
821	1	2026-09-01	2027-01-20
822	2	2026-09-01	2027-01-20
823	1	2026-09-01	2027-01-20
824	2	2026-09-01	2027-01-20
825	1	2026-09-01	2027-01-20
826	2	2026-09-01	2027-01-20
827	1	2026-09-01	2027-01-20
828	2	2026-09-01	2027-01-20
829	1	2026-09-01	2027-01-20
830	2	2026-09-01	2027-01-20
831	1	2026-09-01	2027-01-20
832	2	2026-09-01	2027-01-20
833	1	2026-09-01	2027-01-20
834	2	2026-09-01	2027-01-20
835	1	2026-09-01	2027-01-20
836	2	2026-09-01	2027-01-20
837	1	2026-09-01	2027-01-20
838	2	2026-09-01	2027-01-20
839	1	2026-09-01	2027-01-20
840	2	2026-09-01	2027-01-20
841	1	2026-09-01	2027-01-20
842	2	2026-09-01	2027-01-20
843	1	2026-09-01	2027-01-20
844	2	2026-09-01	2027-01-20
845	1	2026-09-01	2027-01-20
846	2	2026-09-01	2027-01-20
847	1	2026-09-01	2027-01-20
848	2	2026-09-01	2027-01-20
849	1	2026-09-01	2027-01-20
850	2	2026-09-01	2027-01-20
851	1	2026-09-01	2027-01-20
852	2	2026-09-01	2027-01-20
853	1	2026-09-01	2027-01-20
854	2	2026-09-01	2027-01-20
855	1	2026-09-01	2027-01-20
856	2	2026-09-01	2027-01-20
857	1	2026-09-01	2027-01-20
858	2	2026-09-01	2027-01-20
859	1	2026-09-01	2027-01-20
860	2	2026-09-01	2027-01-20
861	1	2026-09-01	2027-01-20
862	2	2026-09-01	2027-01-20
863	1	2026-09-01	2027-01-20
864	2	2026-09-01	2027-01-20
865	1	2026-09-01	2027-01-20
866	2	2026-09-01	2027-01-20
867	1	2026-09-01	2027-01-20
868	2	2026-09-01	2027-01-20
869	1	2026-09-01	2027-01-20
870	2	2026-09-01	2027-01-20
871	1	2026-09-01	2027-01-20
872	2	2026-09-01	2027-01-20
873	1	2026-09-01	2027-01-20
874	2	2026-09-01	2027-01-20
875	1	2026-09-01	2027-01-20
876	2	2026-09-01	2027-01-20
877	1	2026-09-01	2027-01-20
878	2	2026-09-01	2027-01-20
879	1	2026-09-01	2027-01-20
880	2	2026-09-01	2027-01-20
881	1	2026-09-01	2027-01-20
882	2	2026-09-01	2027-01-20
883	1	2026-09-01	2027-01-20
884	2	2026-09-01	2027-01-20
885	1	2026-09-01	2027-01-20
886	2	2026-09-01	2027-01-20
887	1	2026-09-01	2027-01-20
888	2	2026-09-01	2027-01-20
889	1	2026-09-01	2027-01-20
890	2	2026-09-01	2027-01-20
891	1	2026-09-01	2027-01-20
892	2	2026-09-01	2027-01-20
893	1	2026-09-01	2027-01-20
894	2	2026-09-01	2027-01-20
895	1	2026-09-01	2027-01-20
896	2	2026-09-01	2027-01-20
897	1	2026-09-01	2027-01-20
898	2	2026-09-01	2027-01-20
899	1	2026-09-01	2027-01-20
900	2	2026-09-01	2027-01-20
901	1	2026-09-01	2027-01-20
902	2	2026-09-01	2027-01-20
903	1	2026-09-01	2027-01-20
904	2	2026-09-01	2027-01-20
905	1	2026-09-01	2027-01-20
906	2	2026-09-01	2027-01-20
907	1	2026-09-01	2027-01-20
908	2	2026-09-01	2027-01-20
909	1	2026-09-01	2027-01-20
910	2	2026-09-01	2027-01-20
911	1	2026-09-01	2027-01-20
912	2	2026-09-01	2027-01-20
913	1	2026-09-01	2027-01-20
914	2	2026-09-01	2027-01-20
915	1	2026-09-01	2027-01-20
916	2	2026-09-01	2027-01-20
917	1	2026-09-01	2027-01-20
918	2	2026-09-01	2027-01-20
919	1	2026-09-01	2027-01-20
920	2	2026-09-01	2027-01-20
921	1	2026-09-01	2027-01-20
922	2	2026-09-01	2027-01-20
923	1	2026-09-01	2027-01-20
924	2	2026-09-01	2027-01-20
925	1	2026-09-01	2027-01-20
926	2	2026-09-01	2027-01-20
927	1	2026-09-01	2027-01-20
928	2	2026-09-01	2027-01-20
929	1	2026-09-01	2027-01-20
930	2	2026-09-01	2027-01-20
931	1	2026-09-01	2027-01-20
932	2	2026-09-01	2027-01-20
933	1	2026-09-01	2027-01-20
934	2	2026-09-01	2027-01-20
935	1	2026-09-01	2027-01-20
936	2	2026-09-01	2027-01-20
937	1	2026-09-01	2027-01-20
938	2	2026-09-01	2027-01-20
939	1	2026-09-01	2027-01-20
940	2	2026-09-01	2027-01-20
941	1	2026-09-01	2027-01-20
942	2	2026-09-01	2027-01-20
943	1	2026-09-01	2027-01-20
944	2	2026-09-01	2027-01-20
945	1	2026-09-01	2027-01-20
946	2	2026-09-01	2027-01-20
947	1	2026-09-01	2027-01-20
948	2	2026-09-01	2027-01-20
949	1	2026-09-01	2027-01-20
950	2	2026-09-01	2027-01-20
951	1	2026-09-01	2027-01-20
952	2	2026-09-01	2027-01-20
953	1	2026-09-01	2027-01-20
954	2	2026-09-01	2027-01-20
955	1	2026-09-01	2027-01-20
956	2	2026-09-01	2027-01-20
957	1	2026-09-01	2027-01-20
958	2	2026-09-01	2027-01-20
959	1	2026-09-01	2027-01-20
960	2	2026-09-01	2027-01-20
961	1	2026-09-01	2027-01-20
962	2	2026-09-01	2027-01-20
963	1	2026-09-01	2027-01-20
964	2	2026-09-01	2027-01-20
965	1	2026-09-01	2027-01-20
966	2	2026-09-01	2027-01-20
967	1	2026-09-01	2027-01-20
968	2	2026-09-01	2027-01-20
969	1	2026-09-01	2027-01-20
970	2	2026-09-01	2027-01-20
971	1	2026-09-01	2027-01-20
972	2	2026-09-01	2027-01-20
973	1	2026-09-01	2027-01-20
974	2	2026-09-01	2027-01-20
975	1	2026-09-01	2027-01-20
976	2	2026-09-01	2027-01-20
977	1	2026-09-01	2027-01-20
978	2	2026-09-01	2027-01-20
979	1	2026-09-01	2027-01-20
980	2	2026-09-01	2027-01-20
981	1	2026-09-01	2027-01-20
982	2	2026-09-01	2027-01-20
983	1	2026-09-01	2027-01-20
984	2	2026-09-01	2027-01-20
985	1	2026-09-01	2027-01-20
986	2	2026-09-01	2027-01-20
987	1	2026-09-01	2027-01-20
988	2	2026-09-01	2027-01-20
989	1	2026-09-01	2027-01-20
990	2	2026-09-01	2027-01-20
991	1	2026-09-01	2027-01-20
992	2	2026-09-01	2027-01-20
993	1	2026-09-01	2027-01-20
994	2	2026-09-01	2027-01-20
995	1	2026-09-01	2027-01-20
996	2	2026-09-01	2027-01-20
997	1	2026-09-01	2027-01-20
998	2	2026-09-01	2027-01-20
999	1	2026-09-01	2027-01-20
1000	2	2026-09-01	2027-01-20
1001	1	2026-09-01	2027-01-20
1002	2	2026-09-01	2027-01-20
1003	1	2026-09-01	2027-01-20
1004	2	2026-09-01	2027-01-20
1005	1	2026-09-01	2027-01-20
1006	2	2026-09-01	2027-01-20
1007	1	2026-09-01	2027-01-20
1008	2	2026-09-01	2027-01-20
1009	1	2026-09-01	2027-01-20
1010	2	2026-09-01	2027-01-20
1011	1	2026-09-01	2027-01-20
1012	2	2026-09-01	2027-01-20
1013	1	2026-09-01	2027-01-20
1014	2	2026-09-01	2027-01-20
1015	1	2026-09-01	2027-01-20
1016	2	2026-09-01	2027-01-20
1017	1	2026-09-01	2027-01-20
1018	2	2026-09-01	2027-01-20
1019	1	2026-09-01	2027-01-20
1020	2	2026-09-01	2027-01-20
1021	1	2026-09-01	2027-01-20
1022	2	2026-09-01	2027-01-20
1023	1	2026-09-01	2027-01-20
1024	2	2026-09-01	2027-01-20
1025	1	2026-09-01	2027-01-20
1026	2	2026-09-01	2027-01-20
1027	1	2026-09-01	2027-01-20
1028	2	2026-09-01	2027-01-20
1029	1	2026-09-01	2027-01-20
1030	2	2026-09-01	2027-01-20
1031	1	2026-09-01	2027-01-20
1032	2	2026-09-01	2027-01-20
1033	1	2026-09-01	2027-01-20
1034	2	2026-09-01	2027-01-20
1035	1	2026-09-01	2027-01-20
1036	2	2026-09-01	2027-01-20
1037	1	2026-09-01	2027-01-20
1038	2	2026-09-01	2027-01-20
1039	1	2026-09-01	2027-01-20
1040	2	2026-09-01	2027-01-20
1041	1	2026-09-01	2027-01-20
1042	2	2026-09-01	2027-01-20
1043	1	2026-09-01	2027-01-20
1044	2	2026-09-01	2027-01-20
1045	1	2026-09-01	2027-01-20
1046	2	2026-09-01	2027-01-20
1047	1	2026-09-01	2027-01-20
1048	2	2026-09-01	2027-01-20
1049	1	2026-09-01	2027-01-20
1050	2	2026-09-01	2027-01-20
1051	1	2026-09-01	2027-01-20
1052	2	2026-09-01	2027-01-20
1053	1	2026-09-01	2027-01-20
1054	2	2026-09-01	2027-01-20
1055	1	2026-09-01	2027-01-20
1056	2	2026-09-01	2027-01-20
1057	1	2026-09-01	2027-01-20
1058	2	2026-09-01	2027-01-20
1059	1	2026-09-01	2027-01-20
1060	2	2026-09-01	2027-01-20
1061	1	2026-09-01	2027-01-20
1062	2	2026-09-01	2027-01-20
1063	1	2026-09-01	2027-01-20
1064	2	2026-09-01	2027-01-20
1065	1	2026-09-01	2027-01-20
1066	2	2026-09-01	2027-01-20
1067	1	2026-09-01	2027-01-20
1068	2	2026-09-01	2027-01-20
1069	1	2026-09-01	2027-01-20
1070	2	2026-09-01	2027-01-20
1071	1	2026-09-01	2027-01-20
1072	2	2026-09-01	2027-01-20
1073	1	2026-09-01	2027-01-20
1074	2	2026-09-01	2027-01-20
1075	1	2026-09-01	2027-01-20
1076	2	2026-09-01	2027-01-20
1077	1	2026-09-01	2027-01-20
1078	2	2026-09-01	2027-01-20
1079	1	2026-09-01	2027-01-20
1080	2	2026-09-01	2027-01-20
1081	1	2026-09-01	2027-01-20
1082	2	2026-09-01	2027-01-20
1083	1	2026-09-01	2027-01-20
1084	2	2026-09-01	2027-01-20
1085	1	2026-09-01	2027-01-20
1086	2	2026-09-01	2027-01-20
1087	1	2026-09-01	2027-01-20
1088	2	2026-09-01	2027-01-20
1089	1	2026-09-01	2027-01-20
1090	2	2026-09-01	2027-01-20
1091	1	2026-09-01	2027-01-20
1092	2	2026-09-01	2027-01-20
1093	1	2026-09-01	2027-01-20
1094	2	2026-09-01	2027-01-20
1095	1	2026-09-01	2027-01-20
1096	2	2026-09-01	2027-01-20
1097	1	2026-09-01	2027-01-20
1098	2	2026-09-01	2027-01-20
1099	1	2026-09-01	2027-01-20
1100	2	2026-09-01	2027-01-20
1101	1	2026-09-01	2027-01-20
1102	2	2026-09-01	2027-01-20
1103	1	2026-09-01	2027-01-20
1104	2	2026-09-01	2027-01-20
1105	1	2026-09-01	2027-01-20
1106	2	2026-09-01	2027-01-20
1107	1	2026-09-01	2027-01-20
1108	2	2026-09-01	2027-01-20
1109	1	2026-09-01	2027-01-20
1110	2	2026-09-01	2027-01-20
1111	1	2026-09-01	2027-01-20
1112	2	2026-09-01	2027-01-20
1113	1	2026-09-01	2027-01-20
1114	2	2026-09-01	2027-01-20
1115	1	2026-09-01	2027-01-20
1116	2	2026-09-01	2027-01-20
1117	1	2026-09-01	2027-01-20
1118	2	2026-09-01	2027-01-20
1119	1	2026-09-01	2027-01-20
1120	2	2026-09-01	2027-01-20
1121	1	2026-09-01	2027-01-20
1122	2	2026-09-01	2027-01-20
1123	1	2026-09-01	2027-01-20
1124	2	2026-09-01	2027-01-20
1125	1	2026-09-01	2027-01-20
1126	2	2026-09-01	2027-01-20
1127	1	2026-09-01	2027-01-20
1128	2	2026-09-01	2027-01-20
1129	1	2026-09-01	2027-01-20
1130	2	2026-09-01	2027-01-20
1131	1	2026-09-01	2027-01-20
1132	2	2026-09-01	2027-01-20
1133	1	2026-09-01	2027-01-20
1134	2	2026-09-01	2027-01-20
1135	1	2026-09-01	2027-01-20
1136	2	2026-09-01	2027-01-20
1137	1	2026-09-01	2027-01-20
1138	2	2026-09-01	2027-01-20
1139	1	2026-09-01	2027-01-20
1140	2	2026-09-01	2027-01-20
1141	1	2026-09-01	2027-01-20
1142	2	2026-09-01	2027-01-20
1143	1	2026-09-01	2027-01-20
1144	2	2026-09-01	2027-01-20
1145	1	2026-09-01	2027-01-20
1146	2	2026-09-01	2027-01-20
1147	1	2026-09-01	2027-01-20
1148	2	2026-09-01	2027-01-20
1149	1	2026-09-01	2027-01-20
1150	2	2026-09-01	2027-01-20
1151	1	2026-09-01	2027-01-20
1152	2	2026-09-01	2027-01-20
1153	1	2026-09-01	2027-01-20
1154	2	2026-09-01	2027-01-20
1155	1	2026-09-01	2027-01-20
1156	2	2026-09-01	2027-01-20
1157	1	2026-09-01	2027-01-20
1158	2	2026-09-01	2027-01-20
1159	1	2026-09-01	2027-01-20
1160	2	2026-09-01	2027-01-20
1161	1	2026-09-01	2027-01-20
1162	2	2026-09-01	2027-01-20
1163	1	2026-09-01	2027-01-20
1164	2	2026-09-01	2027-01-20
1165	1	2026-09-01	2027-01-20
1166	2	2026-09-01	2027-01-20
1167	1	2026-09-01	2027-01-20
1168	2	2026-09-01	2027-01-20
1169	1	2026-09-01	2027-01-20
1170	2	2026-09-01	2027-01-20
1171	1	2026-09-01	2027-01-20
1172	2	2026-09-01	2027-01-20
1173	1	2026-09-01	2027-01-20
1174	2	2026-09-01	2027-01-20
1175	1	2026-09-01	2027-01-20
1176	2	2026-09-01	2027-01-20
1177	1	2026-09-01	2027-01-20
1178	2	2026-09-01	2027-01-20
1179	1	2026-09-01	2027-01-20
1180	2	2026-09-01	2027-01-20
1181	1	2026-09-01	2027-01-20
1182	2	2026-09-01	2027-01-20
1183	1	2026-09-01	2027-01-20
1184	2	2026-09-01	2027-01-20
1185	1	2026-09-01	2027-01-20
1186	2	2026-09-01	2027-01-20
1187	1	2026-09-01	2027-01-20
1188	2	2026-09-01	2027-01-20
1189	1	2026-09-01	2027-01-20
1190	2	2026-09-01	2027-01-20
1191	1	2026-09-01	2027-01-20
1192	2	2026-09-01	2027-01-20
1193	1	2026-09-01	2027-01-20
1194	2	2026-09-01	2027-01-20
1195	1	2026-09-01	2027-01-20
1196	2	2026-09-01	2027-01-20
1197	1	2026-09-01	2027-01-20
1198	2	2026-09-01	2027-01-20
1199	1	2026-09-01	2027-01-20
1200	2	2026-09-01	2027-01-20
1201	1	2026-09-01	2027-01-20
1202	2	2026-09-01	2027-01-20
1203	1	2026-09-01	2027-01-20
1204	2	2026-09-01	2027-01-20
1205	1	2026-09-01	2027-01-20
1206	2	2026-09-01	2027-01-20
1207	1	2026-09-01	2027-01-20
1208	2	2026-09-01	2027-01-20
1209	1	2026-09-01	2027-01-20
1210	2	2026-09-01	2027-01-20
1211	1	2026-09-01	2027-01-20
1212	2	2026-09-01	2027-01-20
1213	1	2026-09-01	2027-01-20
1214	2	2026-09-01	2027-01-20
1215	1	2026-09-01	2027-01-20
1216	2	2026-09-01	2027-01-20
1217	1	2026-09-01	2027-01-20
1218	2	2026-09-01	2027-01-20
1219	1	2026-09-01	2027-01-20
1220	2	2026-09-01	2027-01-20
1221	1	2026-09-01	2027-01-20
1222	2	2026-09-01	2027-01-20
1223	1	2026-09-01	2027-01-20
1224	2	2026-09-01	2027-01-20
1225	1	2026-09-01	2027-01-20
1226	2	2026-09-01	2027-01-20
1227	1	2026-09-01	2027-01-20
1228	2	2026-09-01	2027-01-20
1229	1	2026-09-01	2027-01-20
1230	2	2026-09-01	2027-01-20
1231	1	2026-09-01	2027-01-20
1232	2	2026-09-01	2027-01-20
1233	1	2026-09-01	2027-01-20
1234	2	2026-09-01	2027-01-20
1235	1	2026-09-01	2027-01-20
1236	2	2026-09-01	2027-01-20
1237	1	2026-09-01	2027-01-20
1238	2	2026-09-01	2027-01-20
1239	1	2026-09-01	2027-01-20
1240	2	2026-09-01	2027-01-20
1241	1	2026-09-01	2027-01-20
1242	2	2026-09-01	2027-01-20
1243	1	2026-09-01	2027-01-20
1244	2	2026-09-01	2027-01-20
1245	1	2026-09-01	2027-01-20
1246	2	2026-09-01	2027-01-20
1247	1	2026-09-01	2027-01-20
1248	2	2026-09-01	2027-01-20
1249	1	2026-09-01	2027-01-20
1250	2	2026-09-01	2027-01-20
1251	1	2026-09-01	2027-01-20
1252	2	2026-09-01	2027-01-20
1253	1	2026-09-01	2027-01-20
1254	2	2026-09-01	2027-01-20
1255	1	2026-09-01	2027-01-20
1256	2	2026-09-01	2027-01-20
1257	1	2026-09-01	2027-01-20
1258	2	2026-09-01	2027-01-20
1259	1	2026-09-01	2027-01-20
1260	2	2026-09-01	2027-01-20
1261	1	2026-09-01	2027-01-20
1262	2	2026-09-01	2027-01-20
1263	1	2026-09-01	2027-01-20
1264	2	2026-09-01	2027-01-20
1265	1	2026-09-01	2027-01-20
1266	2	2026-09-01	2027-01-20
1267	1	2026-09-01	2027-01-20
1268	2	2026-09-01	2027-01-20
1269	1	2026-09-01	2027-01-20
1270	2	2026-09-01	2027-01-20
1271	1	2026-09-01	2027-01-20
1272	2	2026-09-01	2027-01-20
1273	1	2026-09-01	2027-01-20
1274	2	2026-09-01	2027-01-20
1275	1	2026-09-01	2027-01-20
1276	2	2026-09-01	2027-01-20
1277	1	2026-09-01	2027-01-20
1278	2	2026-09-01	2027-01-20
1279	1	2026-09-01	2027-01-20
1280	2	2026-09-01	2027-01-20
1281	1	2026-09-01	2027-01-20
1282	2	2026-09-01	2027-01-20
1283	1	2026-09-01	2027-01-20
1284	2	2026-09-01	2027-01-20
1285	1	2026-09-01	2027-01-20
1286	2	2026-09-01	2027-01-20
1287	1	2026-09-01	2027-01-20
1288	2	2026-09-01	2027-01-20
1289	1	2026-09-01	2027-01-20
1290	2	2026-09-01	2027-01-20
1291	1	2026-09-01	2027-01-20
1292	2	2026-09-01	2027-01-20
1293	1	2026-09-01	2027-01-20
1294	2	2026-09-01	2027-01-20
1295	1	2026-09-01	2027-01-20
1296	2	2026-09-01	2027-01-20
1297	1	2026-09-01	2027-01-20
1298	2	2026-09-01	2027-01-20
1299	1	2026-09-01	2027-01-20
1300	2	2026-09-01	2027-01-20
1301	1	2026-09-01	2027-01-20
1302	2	2026-09-01	2027-01-20
1303	1	2026-09-01	2027-01-20
1304	2	2026-09-01	2027-01-20
1305	1	2026-09-01	2027-01-20
1306	2	2026-09-01	2027-01-20
1307	1	2026-09-01	2027-01-20
1308	2	2026-09-01	2027-01-20
1309	1	2026-09-01	2027-01-20
1310	2	2026-09-01	2027-01-20
1311	1	2026-09-01	2027-01-20
1312	2	2026-09-01	2027-01-20
1313	1	2026-09-01	2027-01-20
1314	2	2026-09-01	2027-01-20
1315	1	2026-09-01	2027-01-20
1316	2	2026-09-01	2027-01-20
1317	1	2026-09-01	2027-01-20
1318	2	2026-09-01	2027-01-20
1319	1	2026-09-01	2027-01-20
1320	2	2026-09-01	2027-01-20
1321	1	2026-09-01	2027-01-20
1322	2	2026-09-01	2027-01-20
1323	1	2026-09-01	2027-01-20
1324	2	2026-09-01	2027-01-20
1325	1	2026-09-01	2027-01-20
1326	2	2026-09-01	2027-01-20
1327	1	2026-09-01	2027-01-20
1328	2	2026-09-01	2027-01-20
1329	1	2026-09-01	2027-01-20
1330	2	2026-09-01	2027-01-20
1331	1	2026-09-01	2027-01-20
1332	2	2026-09-01	2027-01-20
1333	1	2026-09-01	2027-01-20
1334	2	2026-09-01	2027-01-20
1335	1	2026-09-01	2027-01-20
1336	2	2026-09-01	2027-01-20
1337	1	2026-09-01	2027-01-20
1338	2	2026-09-01	2027-01-20
1339	1	2026-09-01	2027-01-20
1340	2	2026-09-01	2027-01-20
1341	1	2026-09-01	2027-01-20
1342	2	2026-09-01	2027-01-20
1343	1	2026-09-01	2027-01-20
1344	2	2026-09-01	2027-01-20
1345	1	2026-09-01	2027-01-20
1346	2	2026-09-01	2027-01-20
1347	1	2026-09-01	2027-01-20
1348	2	2026-09-01	2027-01-20
1349	1	2026-09-01	2027-01-20
1350	2	2026-09-01	2027-01-20
1351	1	2026-09-01	2027-01-20
1352	2	2026-09-01	2027-01-20
1353	1	2026-09-01	2027-01-20
1354	2	2026-09-01	2027-01-20
1355	1	2026-09-01	2027-01-20
1356	2	2026-09-01	2027-01-20
1357	1	2026-09-01	2027-01-20
1358	2	2026-09-01	2027-01-20
1359	1	2026-09-01	2027-01-20
1360	2	2026-09-01	2027-01-20
1361	1	2026-09-01	2027-01-20
1362	2	2026-09-01	2027-01-20
1363	1	2026-09-01	2027-01-20
1364	2	2026-09-01	2027-01-20
1365	1	2026-09-01	2027-01-20
1366	2	2026-09-01	2027-01-20
1367	1	2026-09-01	2027-01-20
1368	2	2026-09-01	2027-01-20
1369	1	2026-09-01	2027-01-20
1370	2	2026-09-01	2027-01-20
1371	1	2026-09-01	2027-01-20
1372	2	2026-09-01	2027-01-20
1373	1	2026-09-01	2027-01-20
1374	2	2026-09-01	2027-01-20
1375	1	2026-09-01	2027-01-20
1376	2	2026-09-01	2027-01-20
1377	1	2026-09-01	2027-01-20
1378	2	2026-09-01	2027-01-20
1379	1	2026-09-01	2027-01-20
1380	2	2026-09-01	2027-01-20
1381	1	2026-09-01	2027-01-20
1382	2	2026-09-01	2027-01-20
1383	1	2026-09-01	2027-01-20
1384	2	2026-09-01	2027-01-20
1385	1	2026-09-01	2027-01-20
1386	2	2026-09-01	2027-01-20
1387	1	2026-09-01	2027-01-20
1388	2	2026-09-01	2027-01-20
1389	1	2026-09-01	2027-01-20
1390	2	2026-09-01	2027-01-20
1391	1	2026-09-01	2027-01-20
1392	2	2026-09-01	2027-01-20
1393	1	2026-09-01	2027-01-20
1394	2	2026-09-01	2027-01-20
1395	1	2026-09-01	2027-01-20
1396	2	2026-09-01	2027-01-20
1397	1	2026-09-01	2027-01-20
1398	2	2026-09-01	2027-01-20
1399	1	2026-09-01	2027-01-20
1400	2	2026-09-01	2027-01-20
1401	1	2026-09-01	2027-01-20
1402	2	2026-09-01	2027-01-20
1403	1	2026-09-01	2027-01-20
1404	2	2026-09-01	2027-01-20
1405	1	2026-09-01	2027-01-20
1406	2	2026-09-01	2027-01-20
1407	1	2026-09-01	2027-01-20
1408	2	2026-09-01	2027-01-20
1409	1	2026-09-01	2027-01-20
1410	2	2026-09-01	2027-01-20
1411	1	2026-09-01	2027-01-20
1412	2	2026-09-01	2027-01-20
1413	1	2026-09-01	2027-01-20
1414	2	2026-09-01	2027-01-20
1415	1	2026-09-01	2027-01-20
1416	2	2026-09-01	2027-01-20
1417	1	2026-09-01	2027-01-20
1418	2	2026-09-01	2027-01-20
1419	1	2026-09-01	2027-01-20
1420	2	2026-09-01	2027-01-20
1421	1	2026-09-01	2027-01-20
1422	2	2026-09-01	2027-01-20
1423	1	2026-09-01	2027-01-20
1424	2	2026-09-01	2027-01-20
1425	1	2026-09-01	2027-01-20
1426	2	2026-09-01	2027-01-20
1427	1	2026-09-01	2027-01-20
1428	2	2026-09-01	2027-01-20
1429	1	2026-09-01	2027-01-20
1430	2	2026-09-01	2027-01-20
1431	1	2026-09-01	2027-01-20
1432	2	2026-09-01	2027-01-20
1433	1	2026-09-01	2027-01-20
1434	2	2026-09-01	2027-01-20
1435	1	2026-09-01	2027-01-20
1436	2	2026-09-01	2027-01-20
1437	1	2026-09-01	2027-01-20
1438	2	2026-09-01	2027-01-20
1439	1	2026-09-01	2027-01-20
1440	2	2026-09-01	2027-01-20
1441	1	2026-09-01	2027-01-20
1442	2	2026-09-01	2027-01-20
1443	1	2026-09-01	2027-01-20
1444	2	2026-09-01	2027-01-20
1445	1	2026-09-01	2027-01-20
1446	2	2026-09-01	2027-01-20
1447	1	2026-09-01	2027-01-20
1448	2	2026-09-01	2027-01-20
1449	1	2026-09-01	2027-01-20
1450	2	2026-09-01	2027-01-20
1451	1	2026-09-01	2027-01-20
1452	2	2026-09-01	2027-01-20
1453	1	2026-09-01	2027-01-20
1454	2	2026-09-01	2027-01-20
1455	1	2026-09-01	2027-01-20
1456	2	2026-09-01	2027-01-20
1457	1	2026-09-01	2027-01-20
1458	2	2026-09-01	2027-01-20
1459	1	2026-09-01	2027-01-20
1460	2	2026-09-01	2027-01-20
1461	1	2026-09-01	2027-01-20
1462	2	2026-09-01	2027-01-20
1463	1	2026-09-01	2027-01-20
1464	2	2026-09-01	2027-01-20
1465	1	2026-09-01	2027-01-20
1466	2	2026-09-01	2027-01-20
1467	1	2026-09-01	2027-01-20
1468	2	2026-09-01	2027-01-20
1469	1	2026-09-01	2027-01-20
1470	2	2026-09-01	2027-01-20
1471	1	2026-09-01	2027-01-20
1472	2	2026-09-01	2027-01-20
1473	1	2026-09-01	2027-01-20
1474	2	2026-09-01	2027-01-20
1475	1	2026-09-01	2027-01-20
1476	2	2026-09-01	2027-01-20
1477	1	2026-09-01	2027-01-20
1478	2	2026-09-01	2027-01-20
1479	1	2026-09-01	2027-01-20
1480	2	2026-09-01	2027-01-20
1481	1	2026-09-01	2027-01-20
1482	2	2026-09-01	2027-01-20
1483	1	2026-09-01	2027-01-20
1484	2	2026-09-01	2027-01-20
1485	1	2026-09-01	2027-01-20
1486	2	2026-09-01	2027-01-20
1487	1	2026-09-01	2027-01-20
1488	2	2026-09-01	2027-01-20
1489	1	2026-09-01	2027-01-20
1490	2	2026-09-01	2027-01-20
1491	1	2026-09-01	2027-01-20
1492	2	2026-09-01	2027-01-20
1493	1	2026-09-01	2027-01-20
1494	2	2026-09-01	2027-01-20
1495	1	2026-09-01	2027-01-20
1496	2	2026-09-01	2027-01-20
1497	1	2026-09-01	2027-01-20
1498	2	2026-09-01	2027-01-20
1499	1	2026-09-01	2027-01-20
1500	2	2026-09-01	2027-01-20
1501	1	2026-09-01	2027-01-20
1502	2	2026-09-01	2027-01-20
1503	1	2026-09-01	2027-01-20
1504	2	2026-09-01	2027-01-20
1505	1	2026-09-01	2027-01-20
1506	2	2026-09-01	2027-01-20
1507	1	2026-09-01	2027-01-20
1508	2	2026-09-01	2027-01-20
1509	1	2026-09-01	2027-01-20
1510	2	2026-09-01	2027-01-20
1511	1	2026-09-01	2027-01-20
1512	2	2026-09-01	2027-01-20
1513	1	2026-09-01	2027-01-20
1514	2	2026-09-01	2027-01-20
1515	1	2026-09-01	2027-01-20
1516	2	2026-09-01	2027-01-20
1517	1	2026-09-01	2027-01-20
1518	2	2026-09-01	2027-01-20
1519	1	2026-09-01	2027-01-20
1520	2	2026-09-01	2027-01-20
1521	1	2026-09-01	2027-01-20
1522	2	2026-09-01	2027-01-20
1523	1	2026-09-01	2027-01-20
1524	2	2026-09-01	2027-01-20
1525	1	2026-09-01	2027-01-20
1526	2	2026-09-01	2027-01-20
1527	1	2026-09-01	2027-01-20
1528	2	2026-09-01	2027-01-20
1529	1	2026-09-01	2027-01-20
1530	2	2026-09-01	2027-01-20
1531	1	2026-09-01	2027-01-20
1532	2	2026-09-01	2027-01-20
1533	1	2026-09-01	2027-01-20
1534	2	2026-09-01	2027-01-20
1535	1	2026-09-01	2027-01-20
1536	2	2026-09-01	2027-01-20
1537	1	2026-09-01	2027-01-20
1538	2	2026-09-01	2027-01-20
1539	1	2026-09-01	2027-01-20
1540	2	2026-09-01	2027-01-20
1541	1	2026-09-01	2027-01-20
1542	2	2026-09-01	2027-01-20
1543	1	2026-09-01	2027-01-20
1544	2	2026-09-01	2027-01-20
1545	1	2026-09-01	2027-01-20
1546	2	2026-09-01	2027-01-20
1547	1	2026-09-01	2027-01-20
1548	2	2026-09-01	2027-01-20
1549	1	2026-09-01	2027-01-20
1550	2	2026-09-01	2027-01-20
1551	1	2026-09-01	2027-01-20
1552	2	2026-09-01	2027-01-20
1553	1	2026-09-01	2027-01-20
1554	2	2026-09-01	2027-01-20
1555	1	2026-09-01	2027-01-20
1556	2	2026-09-01	2027-01-20
1557	1	2026-09-01	2027-01-20
1558	2	2026-09-01	2027-01-20
1559	1	2026-09-01	2027-01-20
1560	2	2026-09-01	2027-01-20
1561	1	2026-09-01	2027-01-20
1562	2	2026-09-01	2027-01-20
1563	1	2026-09-01	2027-01-20
1564	2	2026-09-01	2027-01-20
1565	1	2026-09-01	2027-01-20
1566	2	2026-09-01	2027-01-20
1567	1	2026-09-01	2027-01-20
1568	2	2026-09-01	2027-01-20
1569	1	2026-09-01	2027-01-20
1570	2	2026-09-01	2027-01-20
1571	1	2026-09-01	2027-01-20
1572	2	2026-09-01	2027-01-20
1573	1	2026-09-01	2027-01-20
1574	2	2026-09-01	2027-01-20
1575	1	2026-09-01	2027-01-20
1576	2	2026-09-01	2027-01-20
1577	1	2026-09-01	2027-01-20
1578	2	2026-09-01	2027-01-20
1579	1	2026-09-01	2027-01-20
1580	2	2026-09-01	2027-01-20
1581	1	2026-09-01	2027-01-20
1582	2	2026-09-01	2027-01-20
1583	1	2026-09-01	2027-01-20
1584	2	2026-09-01	2027-01-20
1585	1	2026-09-01	2027-01-20
1586	2	2026-09-01	2027-01-20
1587	1	2026-09-01	2027-01-20
1588	2	2026-09-01	2027-01-20
1589	1	2026-09-01	2027-01-20
1590	2	2026-09-01	2027-01-20
1591	1	2026-09-01	2027-01-20
1592	2	2026-09-01	2027-01-20
1593	1	2026-09-01	2027-01-20
1594	2	2026-09-01	2027-01-20
1595	1	2026-09-01	2027-01-20
1596	2	2026-09-01	2027-01-20
1597	1	2026-09-01	2027-01-20
1598	2	2026-09-01	2027-01-20
1599	1	2026-09-01	2027-01-20
1600	2	2026-09-01	2027-01-20
1601	1	2026-09-01	2027-01-20
1602	2	2026-09-01	2027-01-20
1603	1	2026-09-01	2027-01-20
1604	2	2026-09-01	2027-01-20
1605	1	2026-09-01	2027-01-20
1606	2	2026-09-01	2027-01-20
1607	1	2026-09-01	2027-01-20
1608	2	2026-09-01	2027-01-20
1609	1	2026-09-01	2027-01-20
1610	2	2026-09-01	2027-01-20
1611	1	2026-09-01	2027-01-20
1612	2	2026-09-01	2027-01-20
1613	1	2026-09-01	2027-01-20
1614	2	2026-09-01	2027-01-20
1615	1	2026-09-01	2027-01-20
1616	2	2026-09-01	2027-01-20
1617	1	2026-09-01	2027-01-20
1618	2	2026-09-01	2027-01-20
1619	1	2026-09-01	2027-01-20
1620	2	2026-09-01	2027-01-20
1621	1	2026-09-01	2027-01-20
1622	2	2026-09-01	2027-01-20
1623	1	2026-09-01	2027-01-20
1624	2	2026-09-01	2027-01-20
1625	1	2026-09-01	2027-01-20
1626	2	2026-09-01	2027-01-20
1627	1	2026-09-01	2027-01-20
1628	2	2026-09-01	2027-01-20
1629	1	2026-09-01	2027-01-20
1630	2	2026-09-01	2027-01-20
1631	1	2026-09-01	2027-01-20
1632	2	2026-09-01	2027-01-20
1633	1	2026-09-01	2027-01-20
1634	2	2026-09-01	2027-01-20
1635	1	2026-09-01	2027-01-20
1636	2	2026-09-01	2027-01-20
1637	1	2026-09-01	2027-01-20
1638	2	2026-09-01	2027-01-20
1639	1	2026-09-01	2027-01-20
1640	2	2026-09-01	2027-01-20
1641	1	2026-09-01	2027-01-20
1642	2	2026-09-01	2027-01-20
1643	1	2026-09-01	2027-01-20
1644	2	2026-09-01	2027-01-20
1645	1	2026-09-01	2027-01-20
1646	2	2026-09-01	2027-01-20
1647	1	2026-09-01	2027-01-20
1648	2	2026-09-01	2027-01-20
1649	1	2026-09-01	2027-01-20
1650	2	2026-09-01	2027-01-20
1651	1	2026-09-01	2027-01-20
1652	2	2026-09-01	2027-01-20
1653	1	2026-09-01	2027-01-20
1654	2	2026-09-01	2027-01-20
1655	1	2026-09-01	2027-01-20
1656	2	2026-09-01	2027-01-20
1657	1	2026-09-01	2027-01-20
1658	2	2026-09-01	2027-01-20
1659	1	2026-09-01	2027-01-20
1660	2	2026-09-01	2027-01-20
1661	1	2026-09-01	2027-01-20
1662	2	2026-09-01	2027-01-20
1663	1	2026-09-01	2027-01-20
1664	2	2026-09-01	2027-01-20
1665	1	2026-09-01	2027-01-20
1666	2	2026-09-01	2027-01-20
1667	1	2026-09-01	2027-01-20
1668	2	2026-09-01	2027-01-20
1669	1	2026-09-01	2027-01-20
1670	2	2026-09-01	2027-01-20
1671	1	2026-09-01	2027-01-20
1672	2	2026-09-01	2027-01-20
1673	1	2026-09-01	2027-01-20
1674	2	2026-09-01	2027-01-20
1675	1	2026-09-01	2027-01-20
1676	2	2026-09-01	2027-01-20
1677	1	2026-09-01	2027-01-20
1678	2	2026-09-01	2027-01-20
1679	1	2026-09-01	2027-01-20
1680	2	2026-09-01	2027-01-20
1681	1	2026-09-01	2027-01-20
1682	2	2026-09-01	2027-01-20
1683	1	2026-09-01	2027-01-20
1684	2	2026-09-01	2027-01-20
1685	1	2026-09-01	2027-01-20
1686	2	2026-09-01	2027-01-20
1687	1	2026-09-01	2027-01-20
1688	2	2026-09-01	2027-01-20
1689	1	2026-09-01	2027-01-20
1690	2	2026-09-01	2027-01-20
1691	1	2026-09-01	2027-01-20
1692	2	2026-09-01	2027-01-20
1693	1	2026-09-01	2027-01-20
1694	2	2026-09-01	2027-01-20
1695	1	2026-09-01	2027-01-20
1696	2	2026-09-01	2027-01-20
1697	1	2026-09-01	2027-01-20
1698	2	2026-09-01	2027-01-20
1699	1	2026-09-01	2027-01-20
1700	2	2026-09-01	2027-01-20
1701	1	2026-09-01	2027-01-20
1702	2	2026-09-01	2027-01-20
1703	1	2026-09-01	2027-01-20
1704	2	2026-09-01	2027-01-20
1705	1	2026-09-01	2027-01-20
1706	2	2026-09-01	2027-01-20
1707	1	2026-09-01	2027-01-20
1708	2	2026-09-01	2027-01-20
1709	1	2026-09-01	2027-01-20
1710	2	2026-09-01	2027-01-20
1711	1	2026-09-01	2027-01-20
1712	2	2026-09-01	2027-01-20
1713	1	2026-09-01	2027-01-20
1714	2	2026-09-01	2027-01-20
1715	1	2026-09-01	2027-01-20
1716	2	2026-09-01	2027-01-20
1717	1	2026-09-01	2027-01-20
1718	2	2026-09-01	2027-01-20
1719	1	2026-09-01	2027-01-20
1720	2	2026-09-01	2027-01-20
1721	1	2026-09-01	2027-01-20
1722	2	2026-09-01	2027-01-20
1723	1	2026-09-01	2027-01-20
1724	2	2026-09-01	2027-01-20
1725	1	2026-09-01	2027-01-20
1726	2	2026-09-01	2027-01-20
1727	1	2026-09-01	2027-01-20
1728	2	2026-09-01	2027-01-20
1729	1	2026-09-01	2027-01-20
1730	2	2026-09-01	2027-01-20
1731	1	2026-09-01	2027-01-20
1732	2	2026-09-01	2027-01-20
1733	1	2026-09-01	2027-01-20
1734	2	2026-09-01	2027-01-20
1735	1	2026-09-01	2027-01-20
1736	2	2026-09-01	2027-01-20
1737	1	2026-09-01	2027-01-20
1738	2	2026-09-01	2027-01-20
1739	1	2026-09-01	2027-01-20
1740	2	2026-09-01	2027-01-20
1741	1	2026-09-01	2027-01-20
1742	2	2026-09-01	2027-01-20
1743	1	2026-09-01	2027-01-20
1744	2	2026-09-01	2027-01-20
1745	1	2026-09-01	2027-01-20
1746	2	2026-09-01	2027-01-20
1747	1	2026-09-01	2027-01-20
1748	2	2026-09-01	2027-01-20
1749	1	2026-09-01	2027-01-20
1750	2	2026-09-01	2027-01-20
1751	1	2026-09-01	2027-01-20
1752	2	2026-09-01	2027-01-20
1753	1	2026-09-01	2027-01-20
1754	2	2026-09-01	2027-01-20
1755	1	2026-09-01	2027-01-20
1756	2	2026-09-01	2027-01-20
1757	1	2026-09-01	2027-01-20
1758	2	2026-09-01	2027-01-20
1759	1	2026-09-01	2027-01-20
1760	2	2026-09-01	2027-01-20
1761	1	2026-09-01	2027-01-20
1762	2	2026-09-01	2027-01-20
1763	1	2026-09-01	2027-01-20
1764	2	2026-09-01	2027-01-20
1765	1	2026-09-01	2027-01-20
1766	2	2026-09-01	2027-01-20
1767	1	2026-09-01	2027-01-20
1768	2	2026-09-01	2027-01-20
1769	1	2026-09-01	2027-01-20
1770	2	2026-09-01	2027-01-20
1771	1	2026-09-01	2027-01-20
1772	2	2026-09-01	2027-01-20
1773	1	2026-09-01	2027-01-20
1774	2	2026-09-01	2027-01-20
1775	1	2026-09-01	2027-01-20
1776	2	2026-09-01	2027-01-20
1777	1	2026-09-01	2027-01-20
1778	2	2026-09-01	2027-01-20
1779	1	2026-09-01	2027-01-20
1780	2	2026-09-01	2027-01-20
1781	1	2026-09-01	2027-01-20
1782	2	2026-09-01	2027-01-20
1783	1	2026-09-01	2027-01-20
1784	2	2026-09-01	2027-01-20
1785	1	2026-09-01	2027-01-20
1786	2	2026-09-01	2027-01-20
1787	1	2026-09-01	2027-01-20
1788	2	2026-09-01	2027-01-20
1789	1	2026-09-01	2027-01-20
1790	2	2026-09-01	2027-01-20
1791	1	2026-09-01	2027-01-20
1792	2	2026-09-01	2027-01-20
1793	1	2026-09-01	2027-01-20
1794	2	2026-09-01	2027-01-20
1795	1	2026-09-01	2027-01-20
1796	2	2026-09-01	2027-01-20
1797	1	2026-09-01	2027-01-20
1798	2	2026-09-01	2027-01-20
1799	1	2026-09-01	2027-01-20
1800	2	2026-09-01	2027-01-20
1801	1	2026-09-01	2027-01-20
1802	2	2026-09-01	2027-01-20
1803	1	2026-09-01	2027-01-20
1804	2	2026-09-01	2027-01-20
1805	1	2026-09-01	2027-01-20
1806	2	2026-09-01	2027-01-20
1807	1	2026-09-01	2027-01-20
1808	2	2026-09-01	2027-01-20
1809	1	2026-09-01	2027-01-20
1810	2	2026-09-01	2027-01-20
1811	1	2026-09-01	2027-01-20
1812	2	2026-09-01	2027-01-20
1813	1	2026-09-01	2027-01-20
1814	2	2026-09-01	2027-01-20
1815	1	2026-09-01	2027-01-20
1816	2	2026-09-01	2027-01-20
1817	1	2026-09-01	2027-01-20
1818	2	2026-09-01	2027-01-20
1819	1	2026-09-01	2027-01-20
1820	2	2026-09-01	2027-01-20
1821	1	2026-09-01	2027-01-20
1822	2	2026-09-01	2027-01-20
1823	1	2026-09-01	2027-01-20
1824	2	2026-09-01	2027-01-20
1825	1	2026-09-01	2027-01-20
1826	2	2026-09-01	2027-01-20
1827	1	2026-09-01	2027-01-20
1828	2	2026-09-01	2027-01-20
1829	1	2026-09-01	2027-01-20
1830	2	2026-09-01	2027-01-20
1831	1	2026-09-01	2027-01-20
1832	2	2026-09-01	2027-01-20
1833	1	2026-09-01	2027-01-20
1834	2	2026-09-01	2027-01-20
1835	1	2026-09-01	2027-01-20
1836	2	2026-09-01	2027-01-20
1837	1	2026-09-01	2027-01-20
1838	2	2026-09-01	2027-01-20
1839	1	2026-09-01	2027-01-20
1840	2	2026-09-01	2027-01-20
1841	1	2026-09-01	2027-01-20
1842	2	2026-09-01	2027-01-20
1843	1	2026-09-01	2027-01-20
1844	2	2026-09-01	2027-01-20
1845	1	2026-09-01	2027-01-20
1846	2	2026-09-01	2027-01-20
1847	1	2026-09-01	2027-01-20
1848	2	2026-09-01	2027-01-20
1849	1	2026-09-01	2027-01-20
1850	2	2026-09-01	2027-01-20
1851	1	2026-09-01	2027-01-20
1852	2	2026-09-01	2027-01-20
1853	1	2026-09-01	2027-01-20
1854	2	2026-09-01	2027-01-20
1855	1	2026-09-01	2027-01-20
1856	2	2026-09-01	2027-01-20
1857	1	2026-09-01	2027-01-20
1858	2	2026-09-01	2027-01-20
1859	1	2026-09-01	2027-01-20
1860	2	2026-09-01	2027-01-20
1861	1	2026-09-01	2027-01-20
1862	2	2026-09-01	2027-01-20
1863	1	2026-09-01	2027-01-20
1864	2	2026-09-01	2027-01-20
1865	1	2026-09-01	2027-01-20
1866	2	2026-09-01	2027-01-20
1867	1	2026-09-01	2027-01-20
1868	2	2026-09-01	2027-01-20
1869	1	2026-09-01	2027-01-20
1870	2	2026-09-01	2027-01-20
1871	1	2026-09-01	2027-01-20
1872	2	2026-09-01	2027-01-20
1873	1	2026-09-01	2027-01-20
1874	2	2026-09-01	2027-01-20
1875	1	2026-09-01	2027-01-20
1876	2	2026-09-01	2027-01-20
1877	1	2026-09-01	2027-01-20
1878	2	2026-09-01	2027-01-20
1879	1	2026-09-01	2027-01-20
1880	2	2026-09-01	2027-01-20
1881	1	2026-09-01	2027-01-20
1882	2	2026-09-01	2027-01-20
1883	1	2026-09-01	2027-01-20
1884	2	2026-09-01	2027-01-20
1885	1	2026-09-01	2027-01-20
1886	2	2026-09-01	2027-01-20
1887	1	2026-09-01	2027-01-20
1888	2	2026-09-01	2027-01-20
1889	1	2026-09-01	2027-01-20
1890	2	2026-09-01	2027-01-20
1891	1	2026-09-01	2027-01-20
1892	2	2026-09-01	2027-01-20
1893	1	2026-09-01	2027-01-20
1894	2	2026-09-01	2027-01-20
1895	1	2026-09-01	2027-01-20
1896	2	2026-09-01	2027-01-20
1897	1	2026-09-01	2027-01-20
1898	2	2026-09-01	2027-01-20
1899	1	2026-09-01	2027-01-20
1900	2	2026-09-01	2027-01-20
1901	1	2026-09-01	2027-01-20
1902	2	2026-09-01	2027-01-20
1903	1	2026-09-01	2027-01-20
1904	2	2026-09-01	2027-01-20
1905	1	2026-09-01	2027-01-20
1906	2	2026-09-01	2027-01-20
1907	1	2026-09-01	2027-01-20
1908	2	2026-09-01	2027-01-20
1909	1	2026-09-01	2027-01-20
1910	2	2026-09-01	2027-01-20
1911	1	2026-09-01	2027-01-20
1912	2	2026-09-01	2027-01-20
1913	1	2026-09-01	2027-01-20
1914	2	2026-09-01	2027-01-20
1915	1	2026-09-01	2027-01-20
1916	2	2026-09-01	2027-01-20
1917	1	2026-09-01	2027-01-20
1918	2	2026-09-01	2027-01-20
1919	1	2026-09-01	2027-01-20
1920	2	2026-09-01	2027-01-20
1921	1	2026-09-01	2027-01-20
1922	2	2026-09-01	2027-01-20
1923	1	2026-09-01	2027-01-20
1924	2	2026-09-01	2027-01-20
1925	1	2026-09-01	2027-01-20
1926	2	2026-09-01	2027-01-20
1927	1	2026-09-01	2027-01-20
1928	2	2026-09-01	2027-01-20
1929	1	2026-09-01	2027-01-20
1930	2	2026-09-01	2027-01-20
1931	1	2026-09-01	2027-01-20
1932	2	2026-09-01	2027-01-20
1933	1	2026-09-01	2027-01-20
1934	2	2026-09-01	2027-01-20
1935	1	2026-09-01	2027-01-20
1936	2	2026-09-01	2027-01-20
1937	1	2026-09-01	2027-01-20
1938	2	2026-09-01	2027-01-20
1939	1	2026-09-01	2027-01-20
1940	2	2026-09-01	2027-01-20
1941	1	2026-09-01	2027-01-20
1942	2	2026-09-01	2027-01-20
1943	1	2026-09-01	2027-01-20
1944	2	2026-09-01	2027-01-20
1945	1	2026-09-01	2027-01-20
1946	2	2026-09-01	2027-01-20
1947	1	2026-09-01	2027-01-20
1948	2	2026-09-01	2027-01-20
1949	1	2026-09-01	2027-01-20
1950	2	2026-09-01	2027-01-20
1951	1	2026-09-01	2027-01-20
1952	2	2026-09-01	2027-01-20
1953	1	2026-09-01	2027-01-20
1954	2	2026-09-01	2027-01-20
1955	1	2026-09-01	2027-01-20
1956	2	2026-09-01	2027-01-20
1957	1	2026-09-01	2027-01-20
1958	2	2026-09-01	2027-01-20
1959	1	2026-09-01	2027-01-20
1960	2	2026-09-01	2027-01-20
1961	1	2026-09-01	2027-01-20
1962	2	2026-09-01	2027-01-20
1963	1	2026-09-01	2027-01-20
1964	2	2026-09-01	2027-01-20
1965	1	2026-09-01	2027-01-20
1966	2	2026-09-01	2027-01-20
1967	1	2026-09-01	2027-01-20
1968	2	2026-09-01	2027-01-20
1969	1	2026-09-01	2027-01-20
1970	2	2026-09-01	2027-01-20
1971	1	2026-09-01	2027-01-20
1972	2	2026-09-01	2027-01-20
1973	1	2026-09-01	2027-01-20
1974	2	2026-09-01	2027-01-20
1975	1	2026-09-01	2027-01-20
1976	2	2026-09-01	2027-01-20
1977	1	2026-09-01	2027-01-20
1978	2	2026-09-01	2027-01-20
1979	1	2026-09-01	2027-01-20
1980	2	2026-09-01	2027-01-20
1981	1	2026-09-01	2027-01-20
1982	2	2026-09-01	2027-01-20
1983	1	2026-09-01	2027-01-20
1984	2	2026-09-01	2027-01-20
1985	1	2026-09-01	2027-01-20
1986	2	2026-09-01	2027-01-20
1987	1	2026-09-01	2027-01-20
1988	2	2026-09-01	2027-01-20
1989	1	2026-09-01	2027-01-20
1990	2	2026-09-01	2027-01-20
1991	1	2026-09-01	2027-01-20
1992	2	2026-09-01	2027-01-20
1993	1	2026-09-01	2027-01-20
1994	2	2026-09-01	2027-01-20
1995	1	2026-09-01	2027-01-20
1996	2	2026-09-01	2027-01-20
1997	1	2026-09-01	2027-01-20
1998	2	2026-09-01	2027-01-20
1999	1	2026-09-01	2027-01-20
2000	2	2026-09-01	2027-01-20
2001	1	2026-09-01	2027-01-20
2002	2	2026-09-01	2027-01-20
2003	1	2026-09-01	2027-01-20
2004	2	2026-09-01	2027-01-20
2005	1	2026-09-01	2027-01-20
2006	2	2026-09-01	2027-01-20
2007	1	2026-09-01	2027-01-20
2008	2	2026-09-01	2027-01-20
2009	1	2026-09-01	2027-01-20
2010	2	2026-09-01	2027-01-20
2011	1	2026-09-01	2027-01-20
2012	2	2026-09-01	2027-01-20
2013	1	2026-09-01	2027-01-20
2014	2	2026-09-01	2027-01-20
2015	1	2026-09-01	2027-01-20
2016	2	2026-09-01	2027-01-20
2017	1	2026-09-01	2027-01-20
2018	2	2026-09-01	2027-01-20
2019	1	2026-09-01	2027-01-20
2020	2	2026-09-01	2027-01-20
2021	1	2026-09-01	2027-01-20
2022	2	2026-09-01	2027-01-20
2023	1	2026-09-01	2027-01-20
2024	2	2026-09-01	2027-01-20
2025	1	2026-09-01	2027-01-20
2026	2	2026-09-01	2027-01-20
2027	1	2026-09-01	2027-01-20
2028	2	2026-09-01	2027-01-20
2029	1	2026-09-01	2027-01-20
2030	2	2026-09-01	2027-01-20
2031	1	2026-09-01	2027-01-20
2032	2	2026-09-01	2027-01-20
2033	1	2026-09-01	2027-01-20
2034	2	2026-09-01	2027-01-20
2035	1	2026-09-01	2027-01-20
2036	2	2026-09-01	2027-01-20
2037	1	2026-09-01	2027-01-20
2038	2	2026-09-01	2027-01-20
2039	1	2026-09-01	2027-01-20
2040	2	2026-09-01	2027-01-20
2041	1	2026-09-01	2027-01-20
2042	2	2026-09-01	2027-01-20
2043	1	2026-09-01	2027-01-20
2044	2	2026-09-01	2027-01-20
2045	1	2026-09-01	2027-01-20
2046	2	2026-09-01	2027-01-20
2047	1	2026-09-01	2027-01-20
2048	2	2026-09-01	2027-01-20
2049	1	2026-09-01	2027-01-20
2050	2	2026-09-01	2027-01-20
2051	1	2026-09-01	2027-01-20
2052	2	2026-09-01	2027-01-20
2053	1	2026-09-01	2027-01-20
2054	2	2026-09-01	2027-01-20
2055	1	2026-09-01	2027-01-20
2056	2	2026-09-01	2027-01-20
2057	1	2026-09-01	2027-01-20
2058	2	2026-09-01	2027-01-20
2059	1	2026-09-01	2027-01-20
2060	2	2026-09-01	2027-01-20
2061	1	2026-09-01	2027-01-20
2062	2	2026-09-01	2027-01-20
2063	1	2026-09-01	2027-01-20
2064	2	2026-09-01	2027-01-20
2065	1	2026-09-01	2027-01-20
2066	2	2026-09-01	2027-01-20
2067	1	2026-09-01	2027-01-20
2068	2	2026-09-01	2027-01-20
2069	1	2026-09-01	2027-01-20
2070	2	2026-09-01	2027-01-20
2071	1	2026-09-01	2027-01-20
2072	2	2026-09-01	2027-01-20
2073	1	2026-09-01	2027-01-20
2074	2	2026-09-01	2027-01-20
2075	1	2026-09-01	2027-01-20
2076	2	2026-09-01	2027-01-20
2077	1	2026-09-01	2027-01-20
2078	2	2026-09-01	2027-01-20
2079	1	2026-09-01	2027-01-20
2080	2	2026-09-01	2027-01-20
2081	1	2026-09-01	2027-01-20
2082	2	2026-09-01	2027-01-20
2083	1	2026-09-01	2027-01-20
2084	2	2026-09-01	2027-01-20
2085	1	2026-09-01	2027-01-20
2086	2	2026-09-01	2027-01-20
2087	1	2026-09-01	2027-01-20
2088	2	2026-09-01	2027-01-20
2089	1	2026-09-01	2027-01-20
2090	2	2026-09-01	2027-01-20
2091	1	2026-09-01	2027-01-20
2092	2	2026-09-01	2027-01-20
2093	1	2026-09-01	2027-01-20
2094	2	2026-09-01	2027-01-20
2095	1	2026-09-01	2027-01-20
2096	2	2026-09-01	2027-01-20
2097	1	2026-09-01	2027-01-20
2098	2	2026-09-01	2027-01-20
2099	1	2026-09-01	2027-01-20
2100	2	2026-09-01	2027-01-20
2101	1	2026-09-01	2027-01-20
2102	2	2026-09-01	2027-01-20
2103	1	2026-09-01	2027-01-20
2104	2	2026-09-01	2027-01-20
2105	1	2026-09-01	2027-01-20
2106	2	2026-09-01	2027-01-20
2107	1	2026-09-01	2027-01-20
2108	2	2026-09-01	2027-01-20
2109	1	2026-09-01	2027-01-20
2110	2	2026-09-01	2027-01-20
2111	1	2026-09-01	2027-01-20
2112	2	2026-09-01	2027-01-20
2113	1	2026-09-01	2027-01-20
2114	2	2026-09-01	2027-01-20
2115	1	2026-09-01	2027-01-20
2116	2	2026-09-01	2027-01-20
2117	1	2026-09-01	2027-01-20
2118	2	2026-09-01	2027-01-20
2119	1	2026-09-01	2027-01-20
2120	2	2026-09-01	2027-01-20
2121	1	2026-09-01	2027-01-20
2122	2	2026-09-01	2027-01-20
2123	1	2026-09-01	2027-01-20
2124	2	2026-09-01	2027-01-20
2125	1	2026-09-01	2027-01-20
2126	2	2026-09-01	2027-01-20
2127	1	2026-09-01	2027-01-20
2128	2	2026-09-01	2027-01-20
2129	1	2026-09-01	2027-01-20
2130	2	2026-09-01	2027-01-20
2131	1	2026-09-01	2027-01-20
2132	2	2026-09-01	2027-01-20
2133	1	2026-09-01	2027-01-20
2134	2	2026-09-01	2027-01-20
2135	1	2026-09-01	2027-01-20
2136	2	2026-09-01	2027-01-20
2137	1	2026-09-01	2027-01-20
2138	2	2026-09-01	2027-01-20
2139	1	2026-09-01	2027-01-20
2140	2	2026-09-01	2027-01-20
2141	1	2026-09-01	2027-01-20
2142	2	2026-09-01	2027-01-20
2143	1	2026-09-01	2027-01-20
2144	2	2026-09-01	2027-01-20
2145	1	2026-09-01	2027-01-20
2146	2	2026-09-01	2027-01-20
2147	1	2026-09-01	2027-01-20
2148	2	2026-09-01	2027-01-20
2149	1	2026-09-01	2027-01-20
2150	2	2026-09-01	2027-01-20
2151	1	2026-09-01	2027-01-20
2152	2	2026-09-01	2027-01-20
2153	1	2026-09-01	2027-01-20
2154	2	2026-09-01	2027-01-20
2155	1	2026-09-01	2027-01-20
2156	2	2026-09-01	2027-01-20
2157	1	2026-09-01	2027-01-20
2158	2	2026-09-01	2027-01-20
2159	1	2026-09-01	2027-01-20
2160	2	2026-09-01	2027-01-20
2161	1	2026-09-01	2027-01-20
2162	2	2026-09-01	2027-01-20
2163	1	2026-09-01	2027-01-20
2164	2	2026-09-01	2027-01-20
2165	1	2026-09-01	2027-01-20
2166	2	2026-09-01	2027-01-20
2167	1	2026-09-01	2027-01-20
2168	2	2026-09-01	2027-01-20
2169	1	2026-09-01	2027-01-20
2170	2	2026-09-01	2027-01-20
2171	1	2026-09-01	2027-01-20
2172	2	2026-09-01	2027-01-20
2173	1	2026-09-01	2027-01-20
2174	2	2026-09-01	2027-01-20
2175	1	2026-09-01	2027-01-20
2176	2	2026-09-01	2027-01-20
2177	1	2026-09-01	2027-01-20
2178	2	2026-09-01	2027-01-20
2179	1	2026-09-01	2027-01-20
2180	2	2026-09-01	2027-01-20
2181	1	2026-09-01	2027-01-20
2182	2	2026-09-01	2027-01-20
2183	1	2026-09-01	2027-01-20
2184	2	2026-09-01	2027-01-20
2185	1	2026-09-01	2027-01-20
2186	2	2026-09-01	2027-01-20
2187	1	2026-09-01	2027-01-20
2188	2	2026-09-01	2027-01-20
2189	1	2026-09-01	2027-01-20
2190	2	2026-09-01	2027-01-20
2191	1	2026-09-01	2027-01-20
2192	2	2026-09-01	2027-01-20
2193	1	2026-09-01	2027-01-20
2194	2	2026-09-01	2027-01-20
2195	1	2026-09-01	2027-01-20
2196	2	2026-09-01	2027-01-20
2197	1	2026-09-01	2027-01-20
2198	2	2026-09-01	2027-01-20
2199	1	2026-09-01	2027-01-20
2200	2	2026-09-01	2027-01-20
2201	1	2026-09-01	2027-01-20
2202	2	2026-09-01	2027-01-20
2203	1	2026-09-01	2027-01-20
2204	2	2026-09-01	2027-01-20
2205	1	2026-09-01	2027-01-20
2206	2	2026-09-01	2027-01-20
2207	1	2026-09-01	2027-01-20
2208	2	2026-09-01	2027-01-20
2209	1	2026-09-01	2027-01-20
2210	2	2026-09-01	2027-01-20
2211	1	2026-09-01	2027-01-20
2212	2	2026-09-01	2027-01-20
2213	1	2026-09-01	2027-01-20
2214	2	2026-09-01	2027-01-20
2215	1	2026-09-01	2027-01-20
2216	2	2026-09-01	2027-01-20
2217	1	2026-09-01	2027-01-20
2218	2	2026-09-01	2027-01-20
2219	1	2026-09-01	2027-01-20
2220	2	2026-09-01	2027-01-20
2221	1	2026-09-01	2027-01-20
2222	2	2026-09-01	2027-01-20
2223	1	2026-09-01	2027-01-20
2224	2	2026-09-01	2027-01-20
2225	1	2026-09-01	2027-01-20
2226	2	2026-09-01	2027-01-20
2227	1	2026-09-01	2027-01-20
2228	2	2026-09-01	2027-01-20
2229	1	2026-09-01	2027-01-20
2230	2	2026-09-01	2027-01-20
2231	1	2026-09-01	2027-01-20
2232	2	2026-09-01	2027-01-20
2233	1	2026-09-01	2027-01-20
2234	2	2026-09-01	2027-01-20
2235	1	2026-09-01	2027-01-20
2236	2	2026-09-01	2027-01-20
2237	1	2026-09-01	2027-01-20
2238	2	2026-09-01	2027-01-20
2239	1	2026-09-01	2027-01-20
2240	2	2026-09-01	2027-01-20
2241	1	2026-09-01	2027-01-20
2242	2	2026-09-01	2027-01-20
2243	1	2026-09-01	2027-01-20
2244	2	2026-09-01	2027-01-20
2245	1	2026-09-01	2027-01-20
2246	2	2026-09-01	2027-01-20
2247	1	2026-09-01	2027-01-20
2248	2	2026-09-01	2027-01-20
2249	1	2026-09-01	2027-01-20
2250	2	2026-09-01	2027-01-20
2251	1	2026-09-01	2027-01-20
2252	2	2026-09-01	2027-01-20
2253	1	2026-09-01	2027-01-20
2254	2	2026-09-01	2027-01-20
2255	1	2026-09-01	2027-01-20
2256	2	2026-09-01	2027-01-20
2257	1	2026-09-01	2027-01-20
2258	2	2026-09-01	2027-01-20
2259	1	2026-09-01	2027-01-20
2260	2	2026-09-01	2027-01-20
2261	1	2026-09-01	2027-01-20
2262	2	2026-09-01	2027-01-20
2263	1	2026-09-01	2027-01-20
2264	2	2026-09-01	2027-01-20
2265	1	2026-09-01	2027-01-20
2266	2	2026-09-01	2027-01-20
2267	1	2026-09-01	2027-01-20
2268	2	2026-09-01	2027-01-20
2269	1	2026-09-01	2027-01-20
2270	2	2026-09-01	2027-01-20
2271	1	2026-09-01	2027-01-20
2272	2	2026-09-01	2027-01-20
2273	1	2026-09-01	2027-01-20
2274	2	2026-09-01	2027-01-20
2275	1	2026-09-01	2027-01-20
2276	2	2026-09-01	2027-01-20
2277	1	2026-09-01	2027-01-20
2278	2	2026-09-01	2027-01-20
2279	1	2026-09-01	2027-01-20
2280	2	2026-09-01	2027-01-20
2281	1	2026-09-01	2027-01-20
2282	2	2026-09-01	2027-01-20
2283	1	2026-09-01	2027-01-20
2284	2	2026-09-01	2027-01-20
2285	1	2026-09-01	2027-01-20
2286	2	2026-09-01	2027-01-20
2287	1	2026-09-01	2027-01-20
2288	2	2026-09-01	2027-01-20
2289	1	2026-09-01	2027-01-20
2290	2	2026-09-01	2027-01-20
2291	1	2026-09-01	2027-01-20
2292	2	2026-09-01	2027-01-20
2293	1	2026-09-01	2027-01-20
2294	2	2026-09-01	2027-01-20
2295	1	2026-09-01	2027-01-20
2296	2	2026-09-01	2027-01-20
2297	1	2026-09-01	2027-01-20
2298	2	2026-09-01	2027-01-20
2299	1	2026-09-01	2027-01-20
2300	2	2026-09-01	2027-01-20
2301	1	2026-09-01	2027-01-20
2302	2	2026-09-01	2027-01-20
2303	1	2026-09-01	2027-01-20
2304	2	2026-09-01	2027-01-20
2305	1	2026-09-01	2027-01-20
2306	2	2026-09-01	2027-01-20
2307	1	2026-09-01	2027-01-20
2308	2	2026-09-01	2027-01-20
2309	1	2026-09-01	2027-01-20
2310	2	2026-09-01	2027-01-20
2311	1	2026-09-01	2027-01-20
2312	2	2026-09-01	2027-01-20
2313	1	2026-09-01	2027-01-20
2314	2	2026-09-01	2027-01-20
2315	1	2026-09-01	2027-01-20
2316	2	2026-09-01	2027-01-20
2317	1	2026-09-01	2027-01-20
2318	2	2026-09-01	2027-01-20
2319	1	2026-09-01	2027-01-20
2320	2	2026-09-01	2027-01-20
2321	1	2026-09-01	2027-01-20
2322	2	2026-09-01	2027-01-20
2323	1	2026-09-01	2027-01-20
2324	2	2026-09-01	2027-01-20
2325	1	2026-09-01	2027-01-20
2326	2	2026-09-01	2027-01-20
2327	1	2026-09-01	2027-01-20
2328	2	2026-09-01	2027-01-20
2329	1	2026-09-01	2027-01-20
2330	2	2026-09-01	2027-01-20
2331	1	2026-09-01	2027-01-20
2332	2	2026-09-01	2027-01-20
2333	1	2026-09-01	2027-01-20
2334	2	2026-09-01	2027-01-20
2335	1	2026-09-01	2027-01-20
2336	2	2026-09-01	2027-01-20
2337	1	2026-09-01	2027-01-20
2338	2	2026-09-01	2027-01-20
2339	1	2026-09-01	2027-01-20
2340	2	2026-09-01	2027-01-20
2341	1	2026-09-01	2027-01-20
2342	2	2026-09-01	2027-01-20
2343	1	2026-09-01	2027-01-20
2344	2	2026-09-01	2027-01-20
2345	1	2026-09-01	2027-01-20
2346	2	2026-09-01	2027-01-20
2347	1	2026-09-01	2027-01-20
2348	2	2026-09-01	2027-01-20
2349	1	2026-09-01	2027-01-20
2350	2	2026-09-01	2027-01-20
2351	1	2026-09-01	2027-01-20
2352	2	2026-09-01	2027-01-20
2353	1	2026-09-01	2027-01-20
2354	2	2026-09-01	2027-01-20
2355	1	2026-09-01	2027-01-20
2356	2	2026-09-01	2027-01-20
2357	1	2026-09-01	2027-01-20
2358	2	2026-09-01	2027-01-20
2359	1	2026-09-01	2027-01-20
2360	2	2026-09-01	2027-01-20
2361	1	2026-09-01	2027-01-20
2362	2	2026-09-01	2027-01-20
2363	1	2026-09-01	2027-01-20
2364	2	2026-09-01	2027-01-20
2365	1	2026-09-01	2027-01-20
2366	2	2026-09-01	2027-01-20
2367	1	2026-09-01	2027-01-20
2368	2	2026-09-01	2027-01-20
2369	1	2026-09-01	2027-01-20
2370	2	2026-09-01	2027-01-20
2371	1	2026-09-01	2027-01-20
2372	2	2026-09-01	2027-01-20
2373	1	2026-09-01	2027-01-20
2374	2	2026-09-01	2027-01-20
2375	1	2026-09-01	2027-01-20
2376	2	2026-09-01	2027-01-20
2377	1	2026-09-01	2027-01-20
2378	2	2026-09-01	2027-01-20
2379	1	2026-09-01	2027-01-20
2380	2	2026-09-01	2027-01-20
2381	1	2026-09-01	2027-01-20
2382	2	2026-09-01	2027-01-20
2383	1	2026-09-01	2027-01-20
2384	2	2026-09-01	2027-01-20
2385	1	2026-09-01	2027-01-20
2386	2	2026-09-01	2027-01-20
2387	1	2026-09-01	2027-01-20
2388	2	2026-09-01	2027-01-20
2389	1	2026-09-01	2027-01-20
2390	2	2026-09-01	2027-01-20
2391	1	2026-09-01	2027-01-20
2392	2	2026-09-01	2027-01-20
2393	1	2026-09-01	2027-01-20
2394	2	2026-09-01	2027-01-20
2395	1	2026-09-01	2027-01-20
2396	2	2026-09-01	2027-01-20
2397	1	2026-09-01	2027-01-20
2398	2	2026-09-01	2027-01-20
2399	1	2026-09-01	2027-01-20
2400	2	2026-09-01	2027-01-20
2401	1	2026-09-01	2027-01-20
2402	2	2026-09-01	2027-01-20
2403	1	2026-09-01	2027-01-20
2404	2	2026-09-01	2027-01-20
2405	1	2026-09-01	2027-01-20
2406	2	2026-09-01	2027-01-20
2407	1	2026-09-01	2027-01-20
2408	2	2026-09-01	2027-01-20
2409	1	2026-09-01	2027-01-20
2410	2	2026-09-01	2027-01-20
2411	1	2026-09-01	2027-01-20
2412	2	2026-09-01	2027-01-20
2413	1	2026-09-01	2027-01-20
2414	2	2026-09-01	2027-01-20
2415	1	2026-09-01	2027-01-20
2416	2	2026-09-01	2027-01-20
2417	1	2026-09-01	2027-01-20
2418	2	2026-09-01	2027-01-20
2419	1	2026-09-01	2027-01-20
2420	2	2026-09-01	2027-01-20
2421	1	2026-09-01	2027-01-20
2422	2	2026-09-01	2027-01-20
2423	1	2026-09-01	2027-01-20
2424	2	2026-09-01	2027-01-20
2425	1	2026-09-01	2027-01-20
2426	2	2026-09-01	2027-01-20
2427	1	2026-09-01	2027-01-20
2428	2	2026-09-01	2027-01-20
2429	1	2026-09-01	2027-01-20
2430	2	2026-09-01	2027-01-20
2431	1	2026-09-01	2027-01-20
2432	2	2026-09-01	2027-01-20
2433	1	2026-09-01	2027-01-20
2434	2	2026-09-01	2027-01-20
2435	1	2026-09-01	2027-01-20
2436	2	2026-09-01	2027-01-20
2437	1	2026-09-01	2027-01-20
2438	2	2026-09-01	2027-01-20
2439	1	2026-09-01	2027-01-20
2440	2	2026-09-01	2027-01-20
2441	1	2026-09-01	2027-01-20
2442	2	2026-09-01	2027-01-20
2443	1	2026-09-01	2027-01-20
2444	2	2026-09-01	2027-01-20
2445	1	2026-09-01	2027-01-20
2446	2	2026-09-01	2027-01-20
2447	1	2026-09-01	2027-01-20
2448	2	2026-09-01	2027-01-20
2449	1	2026-09-01	2027-01-20
2450	2	2026-09-01	2027-01-20
2451	1	2026-09-01	2027-01-20
2452	2	2026-09-01	2027-01-20
2453	1	2026-09-01	2027-01-20
2454	2	2026-09-01	2027-01-20
2455	1	2026-09-01	2027-01-20
2456	2	2026-09-01	2027-01-20
2457	1	2026-09-01	2027-01-20
2458	2	2026-09-01	2027-01-20
2459	1	2026-09-01	2027-01-20
2460	2	2026-09-01	2027-01-20
2461	1	2026-09-01	2027-01-20
2462	2	2026-09-01	2027-01-20
2463	1	2026-09-01	2027-01-20
2464	2	2026-09-01	2027-01-20
2465	1	2026-09-01	2027-01-20
2466	2	2026-09-01	2027-01-20
2467	1	2026-09-01	2027-01-20
2468	2	2026-09-01	2027-01-20
2469	1	2026-09-01	2027-01-20
2470	2	2026-09-01	2027-01-20
2471	1	2026-09-01	2027-01-20
2472	2	2026-09-01	2027-01-20
2473	1	2026-09-01	2027-01-20
2474	2	2026-09-01	2027-01-20
2475	1	2026-09-01	2027-01-20
2476	2	2026-09-01	2027-01-20
2477	1	2026-09-01	2027-01-20
2478	2	2026-09-01	2027-01-20
2479	1	2026-09-01	2027-01-20
2480	2	2026-09-01	2027-01-20
2481	1	2026-09-01	2027-01-20
2482	2	2026-09-01	2027-01-20
2483	1	2026-09-01	2027-01-20
2484	2	2026-09-01	2027-01-20
2485	1	2026-09-01	2027-01-20
2486	2	2026-09-01	2027-01-20
2487	1	2026-09-01	2027-01-20
2488	2	2026-09-01	2027-01-20
2489	1	2026-09-01	2027-01-20
2490	2	2026-09-01	2027-01-20
2491	1	2026-09-01	2027-01-20
2492	2	2026-09-01	2027-01-20
2493	1	2026-09-01	2027-01-20
2494	2	2026-09-01	2027-01-20
2495	1	2026-09-01	2027-01-20
2496	2	2026-09-01	2027-01-20
2497	1	2026-09-01	2027-01-20
2498	2	2026-09-01	2027-01-20
2499	1	2026-09-01	2027-01-20
2500	2	2026-09-01	2027-01-20
2501	1	2026-09-01	2027-01-20
2502	2	2026-09-01	2027-01-20
2503	1	2026-09-01	2027-01-20
2504	2	2026-09-01	2027-01-20
2505	1	2026-09-01	2027-01-20
2506	2	2026-09-01	2027-01-20
2507	1	2026-09-01	2027-01-20
2508	2	2026-09-01	2027-01-20
2509	1	2026-09-01	2027-01-20
2510	2	2026-09-01	2027-01-20
2511	1	2026-09-01	2027-01-20
2512	2	2026-09-01	2027-01-20
2513	1	2026-09-01	2027-01-20
2514	2	2026-09-01	2027-01-20
2515	1	2026-09-01	2027-01-20
2516	2	2026-09-01	2027-01-20
2517	1	2026-09-01	2027-01-20
2518	2	2026-09-01	2027-01-20
2519	1	2026-09-01	2027-01-20
2520	2	2026-09-01	2027-01-20
2521	1	2026-09-01	2027-01-20
2522	2	2026-09-01	2027-01-20
2523	1	2026-09-01	2027-01-20
2524	2	2026-09-01	2027-01-20
2525	1	2026-09-01	2027-01-20
2526	2	2026-09-01	2027-01-20
2527	1	2026-09-01	2027-01-20
2528	2	2026-09-01	2027-01-20
2529	1	2026-09-01	2027-01-20
2530	2	2026-09-01	2027-01-20
2531	1	2026-09-01	2027-01-20
2532	2	2026-09-01	2027-01-20
2533	1	2026-09-01	2027-01-20
2534	2	2026-09-01	2027-01-20
2535	1	2026-09-01	2027-01-20
2536	2	2026-09-01	2027-01-20
2537	1	2026-09-01	2027-01-20
2538	2	2026-09-01	2027-01-20
2539	1	2026-09-01	2027-01-20
2540	2	2026-09-01	2027-01-20
2541	1	2026-09-01	2027-01-20
2542	2	2026-09-01	2027-01-20
2543	1	2026-09-01	2027-01-20
2544	2	2026-09-01	2027-01-20
2545	1	2026-09-01	2027-01-20
2546	2	2026-09-01	2027-01-20
2547	1	2026-09-01	2027-01-20
2548	2	2026-09-01	2027-01-20
2549	1	2026-09-01	2027-01-20
2550	2	2026-09-01	2027-01-20
2551	1	2026-09-01	2027-01-20
2552	2	2026-09-01	2027-01-20
2553	1	2026-09-01	2027-01-20
2554	2	2026-09-01	2027-01-20
2555	1	2026-09-01	2027-01-20
2556	2	2026-09-01	2027-01-20
2557	1	2026-09-01	2027-01-20
2558	2	2026-09-01	2027-01-20
2559	1	2026-09-01	2027-01-20
2560	2	2026-09-01	2027-01-20
2561	1	2026-09-01	2027-01-20
2562	2	2026-09-01	2027-01-20
2563	1	2026-09-01	2027-01-20
2564	2	2026-09-01	2027-01-20
2565	1	2026-09-01	2027-01-20
2566	2	2026-09-01	2027-01-20
2567	1	2026-09-01	2027-01-20
2568	2	2026-09-01	2027-01-20
2569	1	2026-09-01	2027-01-20
2570	2	2026-09-01	2027-01-20
2571	1	2026-09-01	2027-01-20
2572	2	2026-09-01	2027-01-20
2573	1	2026-09-01	2027-01-20
2574	2	2026-09-01	2027-01-20
2575	1	2026-09-01	2027-01-20
2576	2	2026-09-01	2027-01-20
2577	1	2026-09-01	2027-01-20
2578	2	2026-09-01	2027-01-20
2579	1	2026-09-01	2027-01-20
2580	2	2026-09-01	2027-01-20
2581	1	2026-09-01	2027-01-20
2582	2	2026-09-01	2027-01-20
2583	1	2026-09-01	2027-01-20
2584	2	2026-09-01	2027-01-20
2585	1	2026-09-01	2027-01-20
2586	2	2026-09-01	2027-01-20
2587	1	2026-09-01	2027-01-20
2588	2	2026-09-01	2027-01-20
2589	1	2026-09-01	2027-01-20
2590	2	2026-09-01	2027-01-20
2591	1	2026-09-01	2027-01-20
2592	2	2026-09-01	2027-01-20
2593	1	2026-09-01	2027-01-20
2594	2	2026-09-01	2027-01-20
2595	1	2026-09-01	2027-01-20
2596	2	2026-09-01	2027-01-20
2597	1	2026-09-01	2027-01-20
2598	2	2026-09-01	2027-01-20
2599	1	2026-09-01	2027-01-20
2600	2	2026-09-01	2027-01-20
2601	1	2026-09-01	2027-01-20
2602	2	2026-09-01	2027-01-20
2603	1	2026-09-01	2027-01-20
2604	2	2026-09-01	2027-01-20
2605	1	2026-09-01	2027-01-20
2606	2	2026-09-01	2027-01-20
2607	1	2026-09-01	2027-01-20
2608	2	2026-09-01	2027-01-20
2609	1	2026-09-01	2027-01-20
2610	2	2026-09-01	2027-01-20
2611	1	2026-09-01	2027-01-20
2612	2	2026-09-01	2027-01-20
2613	1	2026-09-01	2027-01-20
2614	2	2026-09-01	2027-01-20
2615	1	2026-09-01	2027-01-20
2616	2	2026-09-01	2027-01-20
2617	1	2026-09-01	2027-01-20
2618	2	2026-09-01	2027-01-20
2619	1	2026-09-01	2027-01-20
2620	2	2026-09-01	2027-01-20
2621	1	2026-09-01	2027-01-20
2622	2	2026-09-01	2027-01-20
2623	1	2026-09-01	2027-01-20
2624	2	2026-09-01	2027-01-20
2625	1	2026-09-01	2027-01-20
2626	2	2026-09-01	2027-01-20
2627	1	2026-09-01	2027-01-20
2628	2	2026-09-01	2027-01-20
2629	1	2026-09-01	2027-01-20
2630	2	2026-09-01	2027-01-20
2631	1	2026-09-01	2027-01-20
2632	2	2026-09-01	2027-01-20
2633	1	2026-09-01	2027-01-20
2634	2	2026-09-01	2027-01-20
2635	1	2026-09-01	2027-01-20
2636	2	2026-09-01	2027-01-20
2637	1	2026-09-01	2027-01-20
2638	2	2026-09-01	2027-01-20
2639	1	2026-09-01	2027-01-20
2640	2	2026-09-01	2027-01-20
2641	1	2026-09-01	2027-01-20
2642	2	2026-09-01	2027-01-20
2643	1	2026-09-01	2027-01-20
2644	2	2026-09-01	2027-01-20
2645	1	2026-09-01	2027-01-20
2646	2	2026-09-01	2027-01-20
2647	1	2026-09-01	2027-01-20
2648	2	2026-09-01	2027-01-20
2649	1	2026-09-01	2027-01-20
2650	2	2026-09-01	2027-01-20
2651	1	2026-09-01	2027-01-20
2652	2	2026-09-01	2027-01-20
2653	1	2026-09-01	2027-01-20
2654	2	2026-09-01	2027-01-20
2655	1	2026-09-01	2027-01-20
2656	2	2026-09-01	2027-01-20
2657	1	2026-09-01	2027-01-20
2658	2	2026-09-01	2027-01-20
2659	1	2026-09-01	2027-01-20
2660	2	2026-09-01	2027-01-20
2661	1	2026-09-01	2027-01-20
2662	2	2026-09-01	2027-01-20
2663	1	2026-09-01	2027-01-20
2664	2	2026-09-01	2027-01-20
2665	1	2026-09-01	2027-01-20
2666	2	2026-09-01	2027-01-20
2667	1	2026-09-01	2027-01-20
2668	2	2026-09-01	2027-01-20
2669	1	2026-09-01	2027-01-20
2670	2	2026-09-01	2027-01-20
2671	1	2026-09-01	2027-01-20
2672	2	2026-09-01	2027-01-20
2673	1	2026-09-01	2027-01-20
2674	2	2026-09-01	2027-01-20
2675	1	2026-09-01	2027-01-20
2676	2	2026-09-01	2027-01-20
2677	1	2026-09-01	2027-01-20
2678	2	2026-09-01	2027-01-20
2679	1	2026-09-01	2027-01-20
2680	2	2026-09-01	2027-01-20
2681	1	2026-09-01	2027-01-20
2682	2	2026-09-01	2027-01-20
2683	1	2026-09-01	2027-01-20
2684	2	2026-09-01	2027-01-20
2685	1	2026-09-01	2027-01-20
2686	2	2026-09-01	2027-01-20
2687	1	2026-09-01	2027-01-20
2688	2	2026-09-01	2027-01-20
2689	1	2026-09-01	2027-01-20
2690	2	2026-09-01	2027-01-20
2691	1	2026-09-01	2027-01-20
2692	2	2026-09-01	2027-01-20
2693	1	2026-09-01	2027-01-20
2694	2	2026-09-01	2027-01-20
2695	1	2026-09-01	2027-01-20
2696	2	2026-09-01	2027-01-20
2697	1	2026-09-01	2027-01-20
2698	2	2026-09-01	2027-01-20
2699	1	2026-09-01	2027-01-20
2700	2	2026-09-01	2027-01-20
2701	1	2026-09-01	2027-01-20
2702	2	2026-09-01	2027-01-20
2703	1	2026-09-01	2027-01-20
2704	2	2026-09-01	2027-01-20
2705	1	2026-09-01	2027-01-20
2706	2	2026-09-01	2027-01-20
2707	1	2026-09-01	2027-01-20
2708	2	2026-09-01	2027-01-20
2709	1	2026-09-01	2027-01-20
2710	2	2026-09-01	2027-01-20
2711	1	2026-09-01	2027-01-20
2712	2	2026-09-01	2027-01-20
2713	1	2026-09-01	2027-01-20
2714	2	2026-09-01	2027-01-20
2715	1	2026-09-01	2027-01-20
2716	2	2026-09-01	2027-01-20
2717	1	2026-09-01	2027-01-20
2718	2	2026-09-01	2027-01-20
2719	1	2026-09-01	2027-01-20
2720	2	2026-09-01	2027-01-20
2721	1	2026-09-01	2027-01-20
2722	2	2026-09-01	2027-01-20
2723	1	2026-09-01	2027-01-20
2724	2	2026-09-01	2027-01-20
2725	1	2026-09-01	2027-01-20
2726	2	2026-09-01	2027-01-20
2727	1	2026-09-01	2027-01-20
2728	2	2026-09-01	2027-01-20
2729	1	2026-09-01	2027-01-20
2730	2	2026-09-01	2027-01-20
2731	1	2026-09-01	2027-01-20
2732	2	2026-09-01	2027-01-20
2733	1	2026-09-01	2027-01-20
2734	2	2026-09-01	2027-01-20
2735	1	2026-09-01	2027-01-20
2736	2	2026-09-01	2027-01-20
2737	1	2026-09-01	2027-01-20
2738	2	2026-09-01	2027-01-20
2739	1	2026-09-01	2027-01-20
2740	2	2026-09-01	2027-01-20
2741	1	2026-09-01	2027-01-20
2742	2	2026-09-01	2027-01-20
2743	1	2026-09-01	2027-01-20
2744	2	2026-09-01	2027-01-20
2745	1	2026-09-01	2027-01-20
2746	2	2026-09-01	2027-01-20
2747	1	2026-09-01	2027-01-20
2748	2	2026-09-01	2027-01-20
2749	1	2026-09-01	2027-01-20
2750	2	2026-09-01	2027-01-20
2751	1	2026-09-01	2027-01-20
2752	2	2026-09-01	2027-01-20
2753	1	2026-09-01	2027-01-20
2754	2	2026-09-01	2027-01-20
2755	1	2026-09-01	2027-01-20
2756	2	2026-09-01	2027-01-20
2757	1	2026-09-01	2027-01-20
2758	2	2026-09-01	2027-01-20
2759	1	2026-09-01	2027-01-20
2760	2	2026-09-01	2027-01-20
2761	1	2026-09-01	2027-01-20
2762	2	2026-09-01	2027-01-20
2763	1	2026-09-01	2027-01-20
2764	2	2026-09-01	2027-01-20
2765	1	2026-09-01	2027-01-20
2766	2	2026-09-01	2027-01-20
2767	1	2026-09-01	2027-01-20
2768	2	2026-09-01	2027-01-20
2769	1	2026-09-01	2027-01-20
2770	2	2026-09-01	2027-01-20
2771	1	2026-09-01	2027-01-20
2772	2	2026-09-01	2027-01-20
2773	1	2026-09-01	2027-01-20
2774	2	2026-09-01	2027-01-20
2775	1	2026-09-01	2027-01-20
2776	2	2026-09-01	2027-01-20
2777	1	2026-09-01	2027-01-20
2778	2	2026-09-01	2027-01-20
2779	1	2026-09-01	2027-01-20
2780	2	2026-09-01	2027-01-20
2781	1	2026-09-01	2027-01-20
2782	2	2026-09-01	2027-01-20
2783	1	2026-09-01	2027-01-20
2784	2	2026-09-01	2027-01-20
2785	1	2026-09-01	2027-01-20
2786	2	2026-09-01	2027-01-20
2787	1	2026-09-01	2027-01-20
2788	2	2026-09-01	2027-01-20
2789	1	2026-09-01	2027-01-20
2790	2	2026-09-01	2027-01-20
2791	1	2026-09-01	2027-01-20
2792	2	2026-09-01	2027-01-20
2793	1	2026-09-01	2027-01-20
2794	2	2026-09-01	2027-01-20
2795	1	2026-09-01	2027-01-20
2796	2	2026-09-01	2027-01-20
2797	1	2026-09-01	2027-01-20
2798	2	2026-09-01	2027-01-20
2799	1	2026-09-01	2027-01-20
2800	2	2026-09-01	2027-01-20
2801	1	2026-09-01	2027-01-20
2802	2	2026-09-01	2027-01-20
2803	1	2026-09-01	2027-01-20
2804	2	2026-09-01	2027-01-20
2805	1	2026-09-01	2027-01-20
2806	2	2026-09-01	2027-01-20
2807	1	2026-09-01	2027-01-20
2808	2	2026-09-01	2027-01-20
2809	1	2026-09-01	2027-01-20
2810	2	2026-09-01	2027-01-20
2811	1	2026-09-01	2027-01-20
2812	2	2026-09-01	2027-01-20
2813	1	2026-09-01	2027-01-20
2814	2	2026-09-01	2027-01-20
2815	1	2026-09-01	2027-01-20
2816	2	2026-09-01	2027-01-20
2817	1	2026-09-01	2027-01-20
2818	2	2026-09-01	2027-01-20
2819	1	2026-09-01	2027-01-20
2820	2	2026-09-01	2027-01-20
2821	1	2026-09-01	2027-01-20
2822	2	2026-09-01	2027-01-20
2823	1	2026-09-01	2027-01-20
2824	2	2026-09-01	2027-01-20
2825	1	2026-09-01	2027-01-20
2826	2	2026-09-01	2027-01-20
2827	1	2026-09-01	2027-01-20
2828	2	2026-09-01	2027-01-20
2829	1	2026-09-01	2027-01-20
2830	2	2026-09-01	2027-01-20
2831	1	2026-09-01	2027-01-20
2832	2	2026-09-01	2027-01-20
2833	1	2026-09-01	2027-01-20
2834	2	2026-09-01	2027-01-20
2835	1	2026-09-01	2027-01-20
2836	2	2026-09-01	2027-01-20
2837	1	2026-09-01	2027-01-20
2838	2	2026-09-01	2027-01-20
2839	1	2026-09-01	2027-01-20
2840	2	2026-09-01	2027-01-20
2841	1	2026-09-01	2027-01-20
2842	2	2026-09-01	2027-01-20
2843	1	2026-09-01	2027-01-20
2844	2	2026-09-01	2027-01-20
2845	1	2026-09-01	2027-01-20
2846	2	2026-09-01	2027-01-20
2847	1	2026-09-01	2027-01-20
2848	2	2026-09-01	2027-01-20
2849	1	2026-09-01	2027-01-20
2850	2	2026-09-01	2027-01-20
2851	1	2026-09-01	2027-01-20
2852	2	2026-09-01	2027-01-20
2853	1	2026-09-01	2027-01-20
2854	2	2026-09-01	2027-01-20
2855	1	2026-09-01	2027-01-20
2856	2	2026-09-01	2027-01-20
2857	1	2026-09-01	2027-01-20
2858	2	2026-09-01	2027-01-20
2859	1	2026-09-01	2027-01-20
2860	2	2026-09-01	2027-01-20
2861	1	2026-09-01	2027-01-20
2862	2	2026-09-01	2027-01-20
2863	1	2026-09-01	2027-01-20
2864	2	2026-09-01	2027-01-20
2865	1	2026-09-01	2027-01-20
2866	2	2026-09-01	2027-01-20
2867	1	2026-09-01	2027-01-20
2868	2	2026-09-01	2027-01-20
2869	1	2026-09-01	2027-01-20
2870	2	2026-09-01	2027-01-20
2871	1	2026-09-01	2027-01-20
2872	2	2026-09-01	2027-01-20
2873	1	2026-09-01	2027-01-20
2874	2	2026-09-01	2027-01-20
2875	1	2026-09-01	2027-01-20
2876	2	2026-09-01	2027-01-20
2877	1	2026-09-01	2027-01-20
2878	2	2026-09-01	2027-01-20
2879	1	2026-09-01	2027-01-20
2880	2	2026-09-01	2027-01-20
2881	1	2026-09-01	2027-01-20
2882	2	2026-09-01	2027-01-20
2883	1	2026-09-01	2027-01-20
2884	2	2026-09-01	2027-01-20
2885	1	2026-09-01	2027-01-20
2886	2	2026-09-01	2027-01-20
2887	1	2026-09-01	2027-01-20
2888	2	2026-09-01	2027-01-20
2889	1	2026-09-01	2027-01-20
2890	2	2026-09-01	2027-01-20
2891	1	2026-09-01	2027-01-20
2892	2	2026-09-01	2027-01-20
2893	1	2026-09-01	2027-01-20
2894	2	2026-09-01	2027-01-20
2895	1	2026-09-01	2027-01-20
2896	2	2026-09-01	2027-01-20
2897	1	2026-09-01	2027-01-20
2898	2	2026-09-01	2027-01-20
2899	1	2026-09-01	2027-01-20
2900	2	2026-09-01	2027-01-20
2901	1	2026-09-01	2027-01-20
2902	2	2026-09-01	2027-01-20
2903	1	2026-09-01	2027-01-20
2904	2	2026-09-01	2027-01-20
2905	1	2026-09-01	2027-01-20
2906	2	2026-09-01	2027-01-20
2907	1	2026-09-01	2027-01-20
2908	2	2026-09-01	2027-01-20
2909	1	2026-09-01	2027-01-20
2910	2	2026-09-01	2027-01-20
2911	1	2026-09-01	2027-01-20
2912	2	2026-09-01	2027-01-20
2913	1	2026-09-01	2027-01-20
2914	2	2026-09-01	2027-01-20
2915	1	2026-09-01	2027-01-20
2916	2	2026-09-01	2027-01-20
2917	1	2026-09-01	2027-01-20
2918	2	2026-09-01	2027-01-20
2919	1	2026-09-01	2027-01-20
2920	2	2026-09-01	2027-01-20
2921	1	2026-09-01	2027-01-20
2922	2	2026-09-01	2027-01-20
2923	1	2026-09-01	2027-01-20
2924	2	2026-09-01	2027-01-20
2925	1	2026-09-01	2027-01-20
2926	2	2026-09-01	2027-01-20
2927	1	2026-09-01	2027-01-20
2928	2	2026-09-01	2027-01-20
2929	1	2026-09-01	2027-01-20
2930	2	2026-09-01	2027-01-20
2931	1	2026-09-01	2027-01-20
2932	2	2026-09-01	2027-01-20
2933	1	2026-09-01	2027-01-20
2934	2	2026-09-01	2027-01-20
2935	1	2026-09-01	2027-01-20
2936	2	2026-09-01	2027-01-20
2937	1	2026-09-01	2027-01-20
2938	2	2026-09-01	2027-01-20
2939	1	2026-09-01	2027-01-20
2940	2	2026-09-01	2027-01-20
2941	1	2026-09-01	2027-01-20
2942	2	2026-09-01	2027-01-20
2943	1	2026-09-01	2027-01-20
2944	2	2026-09-01	2027-01-20
2945	1	2026-09-01	2027-01-20
2946	2	2026-09-01	2027-01-20
2947	1	2026-09-01	2027-01-20
2948	2	2026-09-01	2027-01-20
2949	1	2026-09-01	2027-01-20
2950	2	2026-09-01	2027-01-20
2951	1	2026-09-01	2027-01-20
2952	2	2026-09-01	2027-01-20
2953	1	2026-09-01	2027-01-20
2954	2	2026-09-01	2027-01-20
2955	1	2026-09-01	2027-01-20
2956	2	2026-09-01	2027-01-20
2957	1	2026-09-01	2027-01-20
2958	2	2026-09-01	2027-01-20
2959	1	2026-09-01	2027-01-20
2960	2	2026-09-01	2027-01-20
2961	1	2026-09-01	2027-01-20
2962	2	2026-09-01	2027-01-20
2963	1	2026-09-01	2027-01-20
2964	2	2026-09-01	2027-01-20
2965	1	2026-09-01	2027-01-20
2966	2	2026-09-01	2027-01-20
2967	1	2026-09-01	2027-01-20
2968	2	2026-09-01	2027-01-20
2969	1	2026-09-01	2027-01-20
2970	2	2026-09-01	2027-01-20
2971	1	2026-09-01	2027-01-20
2972	2	2026-09-01	2027-01-20
2973	1	2026-09-01	2027-01-20
2974	2	2026-09-01	2027-01-20
2975	1	2026-09-01	2027-01-20
2976	2	2026-09-01	2027-01-20
2977	1	2026-09-01	2027-01-20
2978	2	2026-09-01	2027-01-20
2979	1	2026-09-01	2027-01-20
2980	2	2026-09-01	2027-01-20
2981	1	2026-09-01	2027-01-20
2982	2	2026-09-01	2027-01-20
2983	1	2026-09-01	2027-01-20
2984	2	2026-09-01	2027-01-20
2985	1	2026-09-01	2027-01-20
2986	2	2026-09-01	2027-01-20
2987	1	2026-09-01	2027-01-20
2988	2	2026-09-01	2027-01-20
2989	1	2026-09-01	2027-01-20
2990	2	2026-09-01	2027-01-20
2991	1	2026-09-01	2027-01-20
2992	2	2026-09-01	2027-01-20
2993	1	2026-09-01	2027-01-20
2994	2	2026-09-01	2027-01-20
2995	1	2026-09-01	2027-01-20
2996	2	2026-09-01	2027-01-20
2997	1	2026-09-01	2027-01-20
2998	2	2026-09-01	2027-01-20
2999	1	2026-09-01	2027-01-20
3000	2	2026-09-01	2027-01-20
3001	1	2026-09-01	2027-01-20
3002	2	2026-09-01	2027-01-20
3003	1	2026-09-01	2027-01-20
3004	2	2026-09-01	2027-01-20
3005	1	2026-09-01	2027-01-20
3006	2	2026-09-01	2027-01-20
3007	1	2026-09-01	2027-01-20
3008	2	2026-09-01	2027-01-20
3009	1	2026-09-01	2027-01-20
3010	2	2026-09-01	2027-01-20
3011	1	2026-09-01	2027-01-20
3012	2	2026-09-01	2027-01-20
3013	1	2026-09-01	2027-01-20
3014	2	2026-09-01	2027-01-20
3015	1	2026-09-01	2027-01-20
3016	2	2026-09-01	2027-01-20
3017	1	2026-09-01	2027-01-20
3018	2	2026-09-01	2027-01-20
3019	1	2026-09-01	2027-01-20
3020	2	2026-09-01	2027-01-20
3021	1	2026-09-01	2027-01-20
3022	2	2026-09-01	2027-01-20
3023	1	2026-09-01	2027-01-20
3024	2	2026-09-01	2027-01-20
3025	1	2026-09-01	2027-01-20
3026	2	2026-09-01	2027-01-20
3027	1	2026-09-01	2027-01-20
3028	2	2026-09-01	2027-01-20
3029	1	2026-09-01	2027-01-20
3030	2	2026-09-01	2027-01-20
3031	1	2026-09-01	2027-01-20
3032	2	2026-09-01	2027-01-20
3033	1	2026-09-01	2027-01-20
3034	2	2026-09-01	2027-01-20
3035	1	2026-09-01	2027-01-20
3036	2	2026-09-01	2027-01-20
3037	1	2026-09-01	2027-01-20
3038	2	2026-09-01	2027-01-20
3039	1	2026-09-01	2027-01-20
3040	2	2026-09-01	2027-01-20
3041	1	2026-09-01	2027-01-20
3042	2	2026-09-01	2027-01-20
3043	1	2026-09-01	2027-01-20
3044	2	2026-09-01	2027-01-20
3045	1	2026-09-01	2027-01-20
3046	2	2026-09-01	2027-01-20
3047	1	2026-09-01	2027-01-20
3048	2	2026-09-01	2027-01-20
3049	1	2026-09-01	2027-01-20
3050	2	2026-09-01	2027-01-20
3051	1	2026-09-01	2027-01-20
3052	2	2026-09-01	2027-01-20
3053	1	2026-09-01	2027-01-20
3054	2	2026-09-01	2027-01-20
3055	1	2026-09-01	2027-01-20
3056	2	2026-09-01	2027-01-20
3057	1	2026-09-01	2027-01-20
3058	2	2026-09-01	2027-01-20
3059	1	2026-09-01	2027-01-20
3060	2	2026-09-01	2027-01-20
3061	1	2026-09-01	2027-01-20
3062	2	2026-09-01	2027-01-20
3063	1	2026-09-01	2027-01-20
3064	2	2026-09-01	2027-01-20
3065	1	2026-09-01	2027-01-20
3066	2	2026-09-01	2027-01-20
3067	1	2026-09-01	2027-01-20
3068	2	2026-09-01	2027-01-20
3069	1	2026-09-01	2027-01-20
3070	2	2026-09-01	2027-01-20
3071	1	2026-09-01	2027-01-20
3072	2	2026-09-01	2027-01-20
3073	1	2026-09-01	2027-01-20
3074	2	2026-09-01	2027-01-20
3075	1	2026-09-01	2027-01-20
3076	2	2026-09-01	2027-01-20
3077	1	2026-09-01	2027-01-20
3078	2	2026-09-01	2027-01-20
3079	1	2026-09-01	2027-01-20
3080	2	2026-09-01	2027-01-20
3081	1	2026-09-01	2027-01-20
3082	2	2026-09-01	2027-01-20
3083	1	2026-09-01	2027-01-20
3084	2	2026-09-01	2027-01-20
3085	1	2026-09-01	2027-01-20
3086	2	2026-09-01	2027-01-20
3087	1	2026-09-01	2027-01-20
3088	2	2026-09-01	2027-01-20
3089	1	2026-09-01	2027-01-20
3090	2	2026-09-01	2027-01-20
3091	1	2026-09-01	2027-01-20
3092	2	2026-09-01	2027-01-20
3093	1	2026-09-01	2027-01-20
3094	2	2026-09-01	2027-01-20
3095	1	2026-09-01	2027-01-20
3096	2	2026-09-01	2027-01-20
3097	1	2026-09-01	2027-01-20
3098	2	2026-09-01	2027-01-20
3099	1	2026-09-01	2027-01-20
3100	2	2026-09-01	2027-01-20
3101	1	2026-09-01	2027-01-20
3102	2	2026-09-01	2027-01-20
3103	1	2026-09-01	2027-01-20
3104	2	2026-09-01	2027-01-20
3105	1	2026-09-01	2027-01-20
3106	2	2026-09-01	2027-01-20
3107	1	2026-09-01	2027-01-20
3108	2	2026-09-01	2027-01-20
3109	1	2026-09-01	2027-01-20
3110	2	2026-09-01	2027-01-20
3111	1	2026-09-01	2027-01-20
3112	2	2026-09-01	2027-01-20
3113	1	2026-09-01	2027-01-20
3114	2	2026-09-01	2027-01-20
3115	1	2026-09-01	2027-01-20
3116	2	2026-09-01	2027-01-20
3117	1	2026-09-01	2027-01-20
3118	2	2026-09-01	2027-01-20
3119	1	2026-09-01	2027-01-20
3120	2	2026-09-01	2027-01-20
3121	1	2026-09-01	2027-01-20
3122	2	2026-09-01	2027-01-20
3123	1	2026-09-01	2027-01-20
3124	2	2026-09-01	2027-01-20
3125	1	2026-09-01	2027-01-20
3126	2	2026-09-01	2027-01-20
3127	1	2026-09-01	2027-01-20
3128	2	2026-09-01	2027-01-20
3129	1	2026-09-01	2027-01-20
3130	2	2026-09-01	2027-01-20
3131	1	2026-09-01	2027-01-20
3132	2	2026-09-01	2027-01-20
3133	1	2026-09-01	2027-01-20
3134	2	2026-09-01	2027-01-20
3135	1	2026-09-01	2027-01-20
3136	2	2026-09-01	2027-01-20
3137	1	2026-09-01	2027-01-20
3138	2	2026-09-01	2027-01-20
3139	1	2026-09-01	2027-01-20
3140	2	2026-09-01	2027-01-20
3141	1	2026-09-01	2027-01-20
3142	2	2026-09-01	2027-01-20
3143	1	2026-09-01	2027-01-20
3144	2	2026-09-01	2027-01-20
3145	1	2026-09-01	2027-01-20
3146	2	2026-09-01	2027-01-20
3147	1	2026-09-01	2027-01-20
3148	2	2026-09-01	2027-01-20
3149	1	2026-09-01	2027-01-20
3150	2	2026-09-01	2027-01-20
3151	1	2026-09-01	2027-01-20
3152	2	2026-09-01	2027-01-20
3153	1	2026-09-01	2027-01-20
3154	2	2026-09-01	2027-01-20
3155	1	2026-09-01	2027-01-20
3156	2	2026-09-01	2027-01-20
3157	1	2026-09-01	2027-01-20
3158	2	2026-09-01	2027-01-20
3159	1	2026-09-01	2027-01-20
3160	2	2026-09-01	2027-01-20
3161	1	2026-09-01	2027-01-20
3162	2	2026-09-01	2027-01-20
3163	1	2026-09-01	2027-01-20
3164	2	2026-09-01	2027-01-20
3165	1	2026-09-01	2027-01-20
3166	2	2026-09-01	2027-01-20
3167	1	2026-09-01	2027-01-20
3168	2	2026-09-01	2027-01-20
3169	1	2026-09-01	2027-01-20
3170	2	2026-09-01	2027-01-20
3171	1	2026-09-01	2027-01-20
3172	2	2026-09-01	2027-01-20
3173	1	2026-09-01	2027-01-20
3174	2	2026-09-01	2027-01-20
3175	1	2026-09-01	2027-01-20
3176	2	2026-09-01	2027-01-20
3177	1	2026-09-01	2027-01-20
3178	2	2026-09-01	2027-01-20
3179	1	2026-09-01	2027-01-20
3180	2	2026-09-01	2027-01-20
3181	1	2026-09-01	2027-01-20
3182	2	2026-09-01	2027-01-20
3183	1	2026-09-01	2027-01-20
3184	2	2026-09-01	2027-01-20
3185	1	2026-09-01	2027-01-20
3186	2	2026-09-01	2027-01-20
3187	1	2026-09-01	2027-01-20
3188	2	2026-09-01	2027-01-20
3189	1	2026-09-01	2027-01-20
3190	2	2026-09-01	2027-01-20
3191	1	2026-09-01	2027-01-20
3192	2	2026-09-01	2027-01-20
3193	1	2026-09-01	2027-01-20
3194	2	2026-09-01	2027-01-20
3195	1	2026-09-01	2027-01-20
3196	2	2026-09-01	2027-01-20
3197	1	2026-09-01	2027-01-20
3198	2	2026-09-01	2027-01-20
3199	1	2026-09-01	2027-01-20
3200	2	2026-09-01	2027-01-20
3201	1	2026-09-01	2027-01-20
3202	2	2026-09-01	2027-01-20
3203	1	2026-09-01	2027-01-20
3204	2	2026-09-01	2027-01-20
3205	1	2026-09-01	2027-01-20
3206	2	2026-09-01	2027-01-20
3207	1	2026-09-01	2027-01-20
3208	2	2026-09-01	2027-01-20
3209	1	2026-09-01	2027-01-20
3210	2	2026-09-01	2027-01-20
3211	1	2026-09-01	2027-01-20
3212	2	2026-09-01	2027-01-20
3213	1	2026-09-01	2027-01-20
3214	2	2026-09-01	2027-01-20
3215	1	2026-09-01	2027-01-20
3216	2	2026-09-01	2027-01-20
3217	1	2026-09-01	2027-01-20
3218	2	2026-09-01	2027-01-20
3219	1	2026-09-01	2027-01-20
3220	2	2026-09-01	2027-01-20
3221	1	2026-09-01	2027-01-20
3222	2	2026-09-01	2027-01-20
3223	1	2026-09-01	2027-01-20
3224	2	2026-09-01	2027-01-20
3225	1	2026-09-01	2027-01-20
3226	2	2026-09-01	2027-01-20
3227	1	2026-09-01	2027-01-20
3228	2	2026-09-01	2027-01-20
3229	1	2026-09-01	2027-01-20
3230	2	2026-09-01	2027-01-20
3231	1	2026-09-01	2027-01-20
3232	2	2026-09-01	2027-01-20
3233	1	2026-09-01	2027-01-20
3234	2	2026-09-01	2027-01-20
3235	1	2026-09-01	2027-01-20
3236	2	2026-09-01	2027-01-20
3237	1	2026-09-01	2027-01-20
3238	2	2026-09-01	2027-01-20
3239	1	2026-09-01	2027-01-20
3240	2	2026-09-01	2027-01-20
3241	1	2026-09-01	2027-01-20
3242	2	2026-09-01	2027-01-20
3243	1	2026-09-01	2027-01-20
3244	2	2026-09-01	2027-01-20
3245	1	2026-09-01	2027-01-20
3246	2	2026-09-01	2027-01-20
3247	1	2026-09-01	2027-01-20
3248	2	2026-09-01	2027-01-20
3249	1	2026-09-01	2027-01-20
3250	2	2026-09-01	2027-01-20
3251	1	2026-09-01	2027-01-20
3252	2	2026-09-01	2027-01-20
3253	1	2026-09-01	2027-01-20
3254	2	2026-09-01	2027-01-20
3255	1	2026-09-01	2027-01-20
3256	2	2026-09-01	2027-01-20
3257	1	2026-09-01	2027-01-20
3258	2	2026-09-01	2027-01-20
3259	1	2026-09-01	2027-01-20
3260	2	2026-09-01	2027-01-20
3261	1	2026-09-01	2027-01-20
3262	2	2026-09-01	2027-01-20
3263	1	2026-09-01	2027-01-20
3264	2	2026-09-01	2027-01-20
3265	1	2026-09-01	2027-01-20
3266	2	2026-09-01	2027-01-20
3267	1	2026-09-01	2027-01-20
3268	2	2026-09-01	2027-01-20
3269	1	2026-09-01	2027-01-20
3270	2	2026-09-01	2027-01-20
3271	1	2026-09-01	2027-01-20
3272	2	2026-09-01	2027-01-20
3273	1	2026-09-01	2027-01-20
3274	2	2026-09-01	2027-01-20
3275	1	2026-09-01	2027-01-20
3276	2	2026-09-01	2027-01-20
3277	1	2026-09-01	2027-01-20
3278	2	2026-09-01	2027-01-20
3279	1	2026-09-01	2027-01-20
3280	2	2026-09-01	2027-01-20
3281	1	2026-09-01	2027-01-20
3282	2	2026-09-01	2027-01-20
3283	1	2026-09-01	2027-01-20
3284	2	2026-09-01	2027-01-20
3285	1	2026-09-01	2027-01-20
3286	2	2026-09-01	2027-01-20
3287	1	2026-09-01	2027-01-20
3288	2	2026-09-01	2027-01-20
3289	1	2026-09-01	2027-01-20
3290	2	2026-09-01	2027-01-20
3291	1	2026-09-01	2027-01-20
3292	2	2026-09-01	2027-01-20
3293	1	2026-09-01	2027-01-20
3294	2	2026-09-01	2027-01-20
3295	1	2026-09-01	2027-01-20
3296	2	2026-09-01	2027-01-20
3297	1	2026-09-01	2027-01-20
3298	2	2026-09-01	2027-01-20
3299	1	2026-09-01	2027-01-20
3300	2	2026-09-01	2027-01-20
3301	1	2026-09-01	2027-01-20
3302	2	2026-09-01	2027-01-20
3303	1	2026-09-01	2027-01-20
3304	2	2026-09-01	2027-01-20
3305	1	2026-09-01	2027-01-20
3306	2	2026-09-01	2027-01-20
3307	1	2026-09-01	2027-01-20
3308	2	2026-09-01	2027-01-20
3309	1	2026-09-01	2027-01-20
3310	2	2026-09-01	2027-01-20
3311	1	2026-09-01	2027-01-20
3312	2	2026-09-01	2027-01-20
3313	1	2026-09-01	2027-01-20
3314	2	2026-09-01	2027-01-20
3315	1	2026-09-01	2027-01-20
3316	2	2026-09-01	2027-01-20
3317	1	2026-09-01	2027-01-20
3318	2	2026-09-01	2027-01-20
3319	1	2026-09-01	2027-01-20
3320	2	2026-09-01	2027-01-20
3321	1	2026-09-01	2027-01-20
3322	2	2026-09-01	2027-01-20
3323	1	2026-09-01	2027-01-20
3324	2	2026-09-01	2027-01-20
3325	1	2026-09-01	2027-01-20
3326	2	2026-09-01	2027-01-20
3327	1	2026-09-01	2027-01-20
3328	2	2026-09-01	2027-01-20
3329	1	2026-09-01	2027-01-20
3330	2	2026-09-01	2027-01-20
3331	1	2026-09-01	2027-01-20
3332	2	2026-09-01	2027-01-20
3333	1	2026-09-01	2027-01-20
3334	2	2026-09-01	2027-01-20
3335	1	2026-09-01	2027-01-20
3336	2	2026-09-01	2027-01-20
3337	1	2026-09-01	2027-01-20
3338	2	2026-09-01	2027-01-20
3339	1	2026-09-01	2027-01-20
3340	2	2026-09-01	2027-01-20
3341	1	2026-09-01	2027-01-20
3342	2	2026-09-01	2027-01-20
3343	1	2026-09-01	2027-01-20
3344	2	2026-09-01	2027-01-20
3345	1	2026-09-01	2027-01-20
3346	2	2026-09-01	2027-01-20
3347	1	2026-09-01	2027-01-20
3348	2	2026-09-01	2027-01-20
3349	1	2026-09-01	2027-01-20
3350	2	2026-09-01	2027-01-20
3351	1	2026-09-01	2027-01-20
3352	2	2026-09-01	2027-01-20
3353	1	2026-09-01	2027-01-20
3354	2	2026-09-01	2027-01-20
3355	1	2026-09-01	2027-01-20
3356	2	2026-09-01	2027-01-20
3357	1	2026-09-01	2027-01-20
3358	2	2026-09-01	2027-01-20
3359	1	2026-09-01	2027-01-20
3360	2	2026-09-01	2027-01-20
3361	1	2026-09-01	2027-01-20
3362	2	2026-09-01	2027-01-20
3363	1	2026-09-01	2027-01-20
3364	2	2026-09-01	2027-01-20
3365	1	2026-09-01	2027-01-20
3366	2	2026-09-01	2027-01-20
3367	1	2026-09-01	2027-01-20
3368	2	2026-09-01	2027-01-20
3369	1	2026-09-01	2027-01-20
3370	2	2026-09-01	2027-01-20
3371	1	2026-09-01	2027-01-20
3372	2	2026-09-01	2027-01-20
3373	1	2026-09-01	2027-01-20
3374	2	2026-09-01	2027-01-20
3375	1	2026-09-01	2027-01-20
3376	2	2026-09-01	2027-01-20
3377	1	2026-09-01	2027-01-20
3378	2	2026-09-01	2027-01-20
3379	1	2026-09-01	2027-01-20
3380	2	2026-09-01	2027-01-20
3381	1	2026-09-01	2027-01-20
3382	2	2026-09-01	2027-01-20
3383	1	2026-09-01	2027-01-20
3384	2	2026-09-01	2027-01-20
3385	1	2026-09-01	2027-01-20
3386	2	2026-09-01	2027-01-20
3387	1	2026-09-01	2027-01-20
3388	2	2026-09-01	2027-01-20
3389	1	2026-09-01	2027-01-20
3390	2	2026-09-01	2027-01-20
3391	1	2026-09-01	2027-01-20
3392	2	2026-09-01	2027-01-20
3393	1	2026-09-01	2027-01-20
3394	2	2026-09-01	2027-01-20
3395	1	2026-09-01	2027-01-20
3396	2	2026-09-01	2027-01-20
3397	1	2026-09-01	2027-01-20
3398	2	2026-09-01	2027-01-20
3399	1	2026-09-01	2027-01-20
3400	2	2026-09-01	2027-01-20
3401	1	2026-09-01	2027-01-20
3402	2	2026-09-01	2027-01-20
3403	1	2026-09-01	2027-01-20
3404	2	2026-09-01	2027-01-20
3405	1	2026-09-01	2027-01-20
3406	2	2026-09-01	2027-01-20
3407	1	2026-09-01	2027-01-20
3408	2	2026-09-01	2027-01-20
3409	1	2026-09-01	2027-01-20
3410	2	2026-09-01	2027-01-20
3411	1	2026-09-01	2027-01-20
3412	2	2026-09-01	2027-01-20
3413	1	2026-09-01	2027-01-20
3414	2	2026-09-01	2027-01-20
3415	1	2026-09-01	2027-01-20
3416	2	2026-09-01	2027-01-20
3417	1	2026-09-01	2027-01-20
3418	2	2026-09-01	2027-01-20
3419	1	2026-09-01	2027-01-20
3420	2	2026-09-01	2027-01-20
3421	1	2026-09-01	2027-01-20
3422	2	2026-09-01	2027-01-20
3423	1	2026-09-01	2027-01-20
3424	2	2026-09-01	2027-01-20
3425	1	2026-09-01	2027-01-20
3426	2	2026-09-01	2027-01-20
3427	1	2026-09-01	2027-01-20
3428	2	2026-09-01	2027-01-20
3429	1	2026-09-01	2027-01-20
3430	2	2026-09-01	2027-01-20
3431	1	2026-09-01	2027-01-20
3432	2	2026-09-01	2027-01-20
3433	1	2026-09-01	2027-01-20
3434	2	2026-09-01	2027-01-20
3435	1	2026-09-01	2027-01-20
3436	2	2026-09-01	2027-01-20
3437	1	2026-09-01	2027-01-20
3438	2	2026-09-01	2027-01-20
3439	1	2026-09-01	2027-01-20
3440	2	2026-09-01	2027-01-20
3441	1	2026-09-01	2027-01-20
3442	2	2026-09-01	2027-01-20
3443	1	2026-09-01	2027-01-20
3444	2	2026-09-01	2027-01-20
3445	1	2026-09-01	2027-01-20
3446	2	2026-09-01	2027-01-20
3447	1	2026-09-01	2027-01-20
3448	2	2026-09-01	2027-01-20
3449	1	2026-09-01	2027-01-20
3450	2	2026-09-01	2027-01-20
3451	1	2026-09-01	2027-01-20
3452	2	2026-09-01	2027-01-20
3453	1	2026-09-01	2027-01-20
3454	2	2026-09-01	2027-01-20
3455	1	2026-09-01	2027-01-20
3456	2	2026-09-01	2027-01-20
3457	1	2026-09-01	2027-01-20
3458	2	2026-09-01	2027-01-20
3459	1	2026-09-01	2027-01-20
3460	2	2026-09-01	2027-01-20
3461	1	2026-09-01	2027-01-20
3462	2	2026-09-01	2027-01-20
3463	1	2026-09-01	2027-01-20
3464	2	2026-09-01	2027-01-20
3465	1	2026-09-01	2027-01-20
3466	2	2026-09-01	2027-01-20
3467	1	2026-09-01	2027-01-20
3468	2	2026-09-01	2027-01-20
3469	1	2026-09-01	2027-01-20
3470	2	2026-09-01	2027-01-20
3471	1	2026-09-01	2027-01-20
3472	2	2026-09-01	2027-01-20
3473	1	2026-09-01	2027-01-20
3474	2	2026-09-01	2027-01-20
3475	1	2026-09-01	2027-01-20
3476	2	2026-09-01	2027-01-20
3477	1	2026-09-01	2027-01-20
3478	2	2026-09-01	2027-01-20
3479	1	2026-09-01	2027-01-20
3480	2	2026-09-01	2027-01-20
3481	1	2026-09-01	2027-01-20
3482	2	2026-09-01	2027-01-20
3483	1	2026-09-01	2027-01-20
3484	2	2026-09-01	2027-01-20
3485	1	2026-09-01	2027-01-20
3486	2	2026-09-01	2027-01-20
3487	1	2026-09-01	2027-01-20
3488	2	2026-09-01	2027-01-20
3489	1	2026-09-01	2027-01-20
3490	2	2026-09-01	2027-01-20
3491	1	2026-09-01	2027-01-20
3492	2	2026-09-01	2027-01-20
3493	1	2026-09-01	2027-01-20
3494	2	2026-09-01	2027-01-20
3495	1	2026-09-01	2027-01-20
3496	2	2026-09-01	2027-01-20
3497	1	2026-09-01	2027-01-20
3498	2	2026-09-01	2027-01-20
3499	1	2026-09-01	2027-01-20
3500	2	2026-09-01	2027-01-20
3501	1	2026-09-01	2027-01-20
3502	2	2026-09-01	2027-01-20
3503	1	2026-09-01	2027-01-20
3504	2	2026-09-01	2027-01-20
3505	1	2026-09-01	2027-01-20
3506	2	2026-09-01	2027-01-20
3507	1	2026-09-01	2027-01-20
3508	2	2026-09-01	2027-01-20
3509	1	2026-09-01	2027-01-20
3510	2	2026-09-01	2027-01-20
3511	1	2026-09-01	2027-01-20
3512	2	2026-09-01	2027-01-20
3513	1	2026-09-01	2027-01-20
3514	2	2026-09-01	2027-01-20
3515	1	2026-09-01	2027-01-20
3516	2	2026-09-01	2027-01-20
3517	1	2026-09-01	2027-01-20
3518	2	2026-09-01	2027-01-20
3519	1	2026-09-01	2027-01-20
3520	2	2026-09-01	2027-01-20
3521	1	2026-09-01	2027-01-20
3522	2	2026-09-01	2027-01-20
3523	1	2026-09-01	2027-01-20
3524	2	2026-09-01	2027-01-20
3525	1	2026-09-01	2027-01-20
3526	2	2026-09-01	2027-01-20
3527	1	2026-09-01	2027-01-20
3528	2	2026-09-01	2027-01-20
3529	1	2026-09-01	2027-01-20
3530	2	2026-09-01	2027-01-20
3531	1	2026-09-01	2027-01-20
3532	2	2026-09-01	2027-01-20
3533	1	2026-09-01	2027-01-20
3534	2	2026-09-01	2027-01-20
3535	1	2026-09-01	2027-01-20
3536	2	2026-09-01	2027-01-20
3537	1	2026-09-01	2027-01-20
3538	2	2026-09-01	2027-01-20
3539	1	2026-09-01	2027-01-20
3540	2	2026-09-01	2027-01-20
3541	1	2026-09-01	2027-01-20
3542	2	2026-09-01	2027-01-20
3543	1	2026-09-01	2027-01-20
3544	2	2026-09-01	2027-01-20
3545	1	2026-09-01	2027-01-20
3546	2	2026-09-01	2027-01-20
3547	1	2026-09-01	2027-01-20
3548	2	2026-09-01	2027-01-20
3549	1	2026-09-01	2027-01-20
3550	2	2026-09-01	2027-01-20
3551	1	2026-09-01	2027-01-20
3552	2	2026-09-01	2027-01-20
3553	1	2026-09-01	2027-01-20
3554	2	2026-09-01	2027-01-20
3555	1	2026-09-01	2027-01-20
3556	2	2026-09-01	2027-01-20
3557	1	2026-09-01	2027-01-20
3558	2	2026-09-01	2027-01-20
3559	1	2026-09-01	2027-01-20
3560	2	2026-09-01	2027-01-20
3561	1	2026-09-01	2027-01-20
3562	2	2026-09-01	2027-01-20
3563	1	2026-09-01	2027-01-20
3564	2	2026-09-01	2027-01-20
3565	1	2026-09-01	2027-01-20
3566	2	2026-09-01	2027-01-20
3567	1	2026-09-01	2027-01-20
3568	2	2026-09-01	2027-01-20
3569	1	2026-09-01	2027-01-20
3570	2	2026-09-01	2027-01-20
3571	1	2026-09-01	2027-01-20
3572	2	2026-09-01	2027-01-20
3573	1	2026-09-01	2027-01-20
3574	2	2026-09-01	2027-01-20
3575	1	2026-09-01	2027-01-20
3576	2	2026-09-01	2027-01-20
3577	1	2026-09-01	2027-01-20
3578	2	2026-09-01	2027-01-20
3579	1	2026-09-01	2027-01-20
3580	2	2026-09-01	2027-01-20
3581	1	2026-09-01	2027-01-20
3582	2	2026-09-01	2027-01-20
3583	1	2026-09-01	2027-01-20
3584	2	2026-09-01	2027-01-20
3585	1	2026-09-01	2027-01-20
3586	2	2026-09-01	2027-01-20
3587	1	2026-09-01	2027-01-20
3588	2	2026-09-01	2027-01-20
3589	1	2026-09-01	2027-01-20
3590	2	2026-09-01	2027-01-20
3591	1	2026-09-01	2027-01-20
3592	2	2026-09-01	2027-01-20
3593	1	2026-09-01	2027-01-20
3594	2	2026-09-01	2027-01-20
3595	1	2026-09-01	2027-01-20
3596	2	2026-09-01	2027-01-20
3597	1	2026-09-01	2027-01-20
3598	2	2026-09-01	2027-01-20
3599	1	2026-09-01	2027-01-20
3600	2	2026-09-01	2027-01-20
3601	1	2026-09-01	2027-01-20
3602	2	2026-09-01	2027-01-20
3603	1	2026-09-01	2027-01-20
3604	2	2026-09-01	2027-01-20
3605	1	2026-09-01	2027-01-20
3606	2	2026-09-01	2027-01-20
3607	1	2026-09-01	2027-01-20
3608	2	2026-09-01	2027-01-20
3609	1	2026-09-01	2027-01-20
3610	2	2026-09-01	2027-01-20
3611	1	2026-09-01	2027-01-20
3612	2	2026-09-01	2027-01-20
3613	1	2026-09-01	2027-01-20
3614	2	2026-09-01	2027-01-20
3615	1	2026-09-01	2027-01-20
3616	2	2026-09-01	2027-01-20
3617	1	2026-09-01	2027-01-20
3618	2	2026-09-01	2027-01-20
3619	1	2026-09-01	2027-01-20
3620	2	2026-09-01	2027-01-20
3621	1	2026-09-01	2027-01-20
3622	2	2026-09-01	2027-01-20
3623	1	2026-09-01	2027-01-20
3624	2	2026-09-01	2027-01-20
3625	1	2026-09-01	2027-01-20
3626	2	2026-09-01	2027-01-20
3627	1	2026-09-01	2027-01-20
3628	2	2026-09-01	2027-01-20
3629	1	2026-09-01	2027-01-20
3630	2	2026-09-01	2027-01-20
3631	1	2026-09-01	2027-01-20
3632	2	2026-09-01	2027-01-20
3633	1	2026-09-01	2027-01-20
3634	2	2026-09-01	2027-01-20
3635	1	2026-09-01	2027-01-20
3636	2	2026-09-01	2027-01-20
3637	1	2026-09-01	2027-01-20
3638	2	2026-09-01	2027-01-20
3639	1	2026-09-01	2027-01-20
3640	2	2026-09-01	2027-01-20
3641	1	2026-09-01	2027-01-20
3642	2	2026-09-01	2027-01-20
3643	1	2026-09-01	2027-01-20
3644	2	2026-09-01	2027-01-20
3645	1	2026-09-01	2027-01-20
3646	2	2026-09-01	2027-01-20
3647	1	2026-09-01	2027-01-20
3648	2	2026-09-01	2027-01-20
3649	1	2026-09-01	2027-01-20
3650	2	2026-09-01	2027-01-20
3651	1	2026-09-01	2027-01-20
3652	2	2026-09-01	2027-01-20
3653	1	2026-09-01	2027-01-20
3654	2	2026-09-01	2027-01-20
3655	1	2026-09-01	2027-01-20
3656	2	2026-09-01	2027-01-20
3657	1	2026-09-01	2027-01-20
3658	2	2026-09-01	2027-01-20
3659	1	2026-09-01	2027-01-20
3660	2	2026-09-01	2027-01-20
3661	1	2026-09-01	2027-01-20
3662	2	2026-09-01	2027-01-20
3663	1	2026-09-01	2027-01-20
3664	2	2026-09-01	2027-01-20
3665	1	2026-09-01	2027-01-20
3666	2	2026-09-01	2027-01-20
3667	1	2026-09-01	2027-01-20
3668	2	2026-09-01	2027-01-20
3669	1	2026-09-01	2027-01-20
3670	2	2026-09-01	2027-01-20
3671	1	2026-09-01	2027-01-20
3672	2	2026-09-01	2027-01-20
3673	1	2026-09-01	2027-01-20
3674	2	2026-09-01	2027-01-20
3675	1	2026-09-01	2027-01-20
3676	2	2026-09-01	2027-01-20
3677	1	2026-09-01	2027-01-20
3678	2	2026-09-01	2027-01-20
3679	1	2026-09-01	2027-01-20
3680	2	2026-09-01	2027-01-20
3681	1	2026-09-01	2027-01-20
3682	2	2026-09-01	2027-01-20
3683	1	2026-09-01	2027-01-20
3684	2	2026-09-01	2027-01-20
3685	1	2026-09-01	2027-01-20
3686	2	2026-09-01	2027-01-20
3687	1	2026-09-01	2027-01-20
3688	2	2026-09-01	2027-01-20
3689	1	2026-09-01	2027-01-20
3690	2	2026-09-01	2027-01-20
3691	1	2026-09-01	2027-01-20
3692	2	2026-09-01	2027-01-20
3693	1	2026-09-01	2027-01-20
3694	2	2026-09-01	2027-01-20
3695	1	2026-09-01	2027-01-20
3696	2	2026-09-01	2027-01-20
3697	1	2026-09-01	2027-01-20
3698	2	2026-09-01	2027-01-20
3699	1	2026-09-01	2027-01-20
3700	2	2026-09-01	2027-01-20
3701	1	2026-09-01	2027-01-20
3702	2	2026-09-01	2027-01-20
3703	1	2026-09-01	2027-01-20
3704	2	2026-09-01	2027-01-20
3705	1	2026-09-01	2027-01-20
3706	2	2026-09-01	2027-01-20
3707	1	2026-09-01	2027-01-20
3708	2	2026-09-01	2027-01-20
3709	1	2026-09-01	2027-01-20
3710	2	2026-09-01	2027-01-20
3711	1	2026-09-01	2027-01-20
3712	2	2026-09-01	2027-01-20
3713	1	2026-09-01	2027-01-20
3714	2	2026-09-01	2027-01-20
3715	1	2026-09-01	2027-01-20
3716	2	2026-09-01	2027-01-20
3717	1	2026-09-01	2027-01-20
3718	2	2026-09-01	2027-01-20
3719	1	2026-09-01	2027-01-20
3720	2	2026-09-01	2027-01-20
3721	1	2026-09-01	2027-01-20
3722	2	2026-09-01	2027-01-20
3723	1	2026-09-01	2027-01-20
3724	2	2026-09-01	2027-01-20
3725	1	2026-09-01	2027-01-20
3726	2	2026-09-01	2027-01-20
3727	1	2026-09-01	2027-01-20
3728	2	2026-09-01	2027-01-20
3729	1	2026-09-01	2027-01-20
3730	2	2026-09-01	2027-01-20
3731	1	2026-09-01	2027-01-20
3732	2	2026-09-01	2027-01-20
3733	1	2026-09-01	2027-01-20
3734	2	2026-09-01	2027-01-20
3735	1	2026-09-01	2027-01-20
3736	2	2026-09-01	2027-01-20
3737	1	2026-09-01	2027-01-20
3738	2	2026-09-01	2027-01-20
3739	1	2026-09-01	2027-01-20
3740	2	2026-09-01	2027-01-20
3741	1	2026-09-01	2027-01-20
3742	2	2026-09-01	2027-01-20
3743	1	2026-09-01	2027-01-20
3744	2	2026-09-01	2027-01-20
3745	1	2026-09-01	2027-01-20
3746	2	2026-09-01	2027-01-20
3747	1	2026-09-01	2027-01-20
3748	2	2026-09-01	2027-01-20
3749	1	2026-09-01	2027-01-20
3750	2	2026-09-01	2027-01-20
3751	1	2026-09-01	2027-01-20
3752	2	2026-09-01	2027-01-20
3753	1	2026-09-01	2027-01-20
3754	2	2026-09-01	2027-01-20
3755	1	2026-09-01	2027-01-20
3756	2	2026-09-01	2027-01-20
3757	1	2026-09-01	2027-01-20
3758	2	2026-09-01	2027-01-20
3759	1	2026-09-01	2027-01-20
3760	2	2026-09-01	2027-01-20
3761	1	2026-09-01	2027-01-20
3762	2	2026-09-01	2027-01-20
3763	1	2026-09-01	2027-01-20
3764	2	2026-09-01	2027-01-20
3765	1	2026-09-01	2027-01-20
3766	2	2026-09-01	2027-01-20
3767	1	2026-09-01	2027-01-20
3768	2	2026-09-01	2027-01-20
3769	1	2026-09-01	2027-01-20
3770	2	2026-09-01	2027-01-20
3771	1	2026-09-01	2027-01-20
3772	2	2026-09-01	2027-01-20
3773	1	2026-09-01	2027-01-20
3774	2	2026-09-01	2027-01-20
3775	1	2026-09-01	2027-01-20
3776	2	2026-09-01	2027-01-20
3777	1	2026-09-01	2027-01-20
3778	2	2026-09-01	2027-01-20
3779	1	2026-09-01	2027-01-20
3780	2	2026-09-01	2027-01-20
3781	1	2026-09-01	2027-01-20
3782	2	2026-09-01	2027-01-20
3783	1	2026-09-01	2027-01-20
3784	2	2026-09-01	2027-01-20
3785	1	2026-09-01	2027-01-20
3786	2	2026-09-01	2027-01-20
3787	1	2026-09-01	2027-01-20
3788	2	2026-09-01	2027-01-20
3789	1	2026-09-01	2027-01-20
3790	2	2026-09-01	2027-01-20
3791	1	2026-09-01	2027-01-20
3792	2	2026-09-01	2027-01-20
3793	1	2026-09-01	2027-01-20
3794	2	2026-09-01	2027-01-20
3795	1	2026-09-01	2027-01-20
3796	2	2026-09-01	2027-01-20
3797	1	2026-09-01	2027-01-20
3798	2	2026-09-01	2027-01-20
3799	1	2026-09-01	2027-01-20
3800	2	2026-09-01	2027-01-20
3801	1	2026-09-01	2027-01-20
3802	2	2026-09-01	2027-01-20
3803	1	2026-09-01	2027-01-20
3804	2	2026-09-01	2027-01-20
3805	1	2026-09-01	2027-01-20
3806	2	2026-09-01	2027-01-20
3807	1	2026-09-01	2027-01-20
3808	2	2026-09-01	2027-01-20
3809	1	2026-09-01	2027-01-20
3810	2	2026-09-01	2027-01-20
3811	1	2026-09-01	2027-01-20
3812	2	2026-09-01	2027-01-20
3813	1	2026-09-01	2027-01-20
3814	2	2026-09-01	2027-01-20
3815	1	2026-09-01	2027-01-20
3816	2	2026-09-01	2027-01-20
3817	1	2026-09-01	2027-01-20
3818	2	2026-09-01	2027-01-20
3819	1	2026-09-01	2027-01-20
3820	2	2026-09-01	2027-01-20
3821	1	2026-09-01	2027-01-20
3822	2	2026-09-01	2027-01-20
3823	1	2026-09-01	2027-01-20
3824	2	2026-09-01	2027-01-20
3825	1	2026-09-01	2027-01-20
3826	2	2026-09-01	2027-01-20
3827	1	2026-09-01	2027-01-20
3828	2	2026-09-01	2027-01-20
3829	1	2026-09-01	2027-01-20
3830	2	2026-09-01	2027-01-20
3831	1	2026-09-01	2027-01-20
3832	2	2026-09-01	2027-01-20
3833	1	2026-09-01	2027-01-20
3834	2	2026-09-01	2027-01-20
3835	1	2026-09-01	2027-01-20
3836	2	2026-09-01	2027-01-20
3837	1	2026-09-01	2027-01-20
3838	2	2026-09-01	2027-01-20
3839	1	2026-09-01	2027-01-20
3840	2	2026-09-01	2027-01-20
3841	1	2026-09-01	2027-01-20
3842	2	2026-09-01	2027-01-20
3843	1	2026-09-01	2027-01-20
3844	2	2026-09-01	2027-01-20
3845	1	2026-09-01	2027-01-20
3846	2	2026-09-01	2027-01-20
3847	1	2026-09-01	2027-01-20
3848	2	2026-09-01	2027-01-20
3849	1	2026-09-01	2027-01-20
3850	2	2026-09-01	2027-01-20
3851	1	2026-09-01	2027-01-20
3852	2	2026-09-01	2027-01-20
3853	1	2026-09-01	2027-01-20
3854	2	2026-09-01	2027-01-20
3855	1	2026-09-01	2027-01-20
3856	2	2026-09-01	2027-01-20
3857	1	2026-09-01	2027-01-20
3858	2	2026-09-01	2027-01-20
3859	1	2026-09-01	2027-01-20
3860	2	2026-09-01	2027-01-20
3861	1	2026-09-01	2027-01-20
3862	2	2026-09-01	2027-01-20
3863	1	2026-09-01	2027-01-20
3864	2	2026-09-01	2027-01-20
3865	1	2026-09-01	2027-01-20
3866	2	2026-09-01	2027-01-20
3867	1	2026-09-01	2027-01-20
3868	2	2026-09-01	2027-01-20
3869	1	2026-09-01	2027-01-20
3870	2	2026-09-01	2027-01-20
3871	1	2026-09-01	2027-01-20
3872	2	2026-09-01	2027-01-20
3873	1	2026-09-01	2027-01-20
3874	2	2026-09-01	2027-01-20
3875	1	2026-09-01	2027-01-20
3876	2	2026-09-01	2027-01-20
3877	1	2026-09-01	2027-01-20
3878	2	2026-09-01	2027-01-20
3879	1	2026-09-01	2027-01-20
3880	2	2026-09-01	2027-01-20
3881	1	2026-09-01	2027-01-20
3882	2	2026-09-01	2027-01-20
3883	1	2026-09-01	2027-01-20
3884	2	2026-09-01	2027-01-20
3885	1	2026-09-01	2027-01-20
3886	2	2026-09-01	2027-01-20
3887	1	2026-09-01	2027-01-20
3888	2	2026-09-01	2027-01-20
3889	1	2026-09-01	2027-01-20
3890	2	2026-09-01	2027-01-20
3891	1	2026-09-01	2027-01-20
3892	2	2026-09-01	2027-01-20
3893	1	2026-09-01	2027-01-20
3894	2	2026-09-01	2027-01-20
3895	1	2026-09-01	2027-01-20
3896	2	2026-09-01	2027-01-20
3897	1	2026-09-01	2027-01-20
3898	2	2026-09-01	2027-01-20
3899	1	2026-09-01	2027-01-20
3900	2	2026-09-01	2027-01-20
3901	1	2026-09-01	2027-01-20
3902	2	2026-09-01	2027-01-20
3903	1	2026-09-01	2027-01-20
3904	2	2026-09-01	2027-01-20
3905	1	2026-09-01	2027-01-20
3906	2	2026-09-01	2027-01-20
3907	1	2026-09-01	2027-01-20
3908	2	2026-09-01	2027-01-20
3909	1	2026-09-01	2027-01-20
3910	2	2026-09-01	2027-01-20
3911	1	2026-09-01	2027-01-20
3912	2	2026-09-01	2027-01-20
3913	1	2026-09-01	2027-01-20
3914	2	2026-09-01	2027-01-20
3915	1	2026-09-01	2027-01-20
3916	2	2026-09-01	2027-01-20
3917	1	2026-09-01	2027-01-20
3918	2	2026-09-01	2027-01-20
3919	1	2026-09-01	2027-01-20
3920	2	2026-09-01	2027-01-20
3921	1	2026-09-01	2027-01-20
3922	2	2026-09-01	2027-01-20
3923	1	2026-09-01	2027-01-20
3924	2	2026-09-01	2027-01-20
3925	1	2026-09-01	2027-01-20
3926	2	2026-09-01	2027-01-20
3927	1	2026-09-01	2027-01-20
3928	2	2026-09-01	2027-01-20
3929	1	2026-09-01	2027-01-20
3930	2	2026-09-01	2027-01-20
3931	1	2026-09-01	2027-01-20
3932	2	2026-09-01	2027-01-20
3933	1	2026-09-01	2027-01-20
3934	2	2026-09-01	2027-01-20
3935	1	2026-09-01	2027-01-20
3936	2	2026-09-01	2027-01-20
3937	1	2026-09-01	2027-01-20
3938	2	2026-09-01	2027-01-20
3939	1	2026-09-01	2027-01-20
3940	2	2026-09-01	2027-01-20
3941	1	2026-09-01	2027-01-20
3942	2	2026-09-01	2027-01-20
3943	1	2026-09-01	2027-01-20
3944	2	2026-09-01	2027-01-20
3945	1	2026-09-01	2027-01-20
3946	2	2026-09-01	2027-01-20
3947	1	2026-09-01	2027-01-20
3948	2	2026-09-01	2027-01-20
3949	1	2026-09-01	2027-01-20
3950	2	2026-09-01	2027-01-20
3951	1	2026-09-01	2027-01-20
3952	2	2026-09-01	2027-01-20
3953	1	2026-09-01	2027-01-20
3954	2	2026-09-01	2027-01-20
3955	1	2026-09-01	2027-01-20
3956	2	2026-09-01	2027-01-20
3957	1	2026-09-01	2027-01-20
3958	2	2026-09-01	2027-01-20
3959	1	2026-09-01	2027-01-20
3960	2	2026-09-01	2027-01-20
3961	1	2026-09-01	2027-01-20
3962	2	2026-09-01	2027-01-20
3963	1	2026-09-01	2027-01-20
3964	2	2026-09-01	2027-01-20
3965	1	2026-09-01	2027-01-20
3966	2	2026-09-01	2027-01-20
3967	1	2026-09-01	2027-01-20
3968	2	2026-09-01	2027-01-20
3969	1	2026-09-01	2027-01-20
3970	2	2026-09-01	2027-01-20
3971	1	2026-09-01	2027-01-20
3972	2	2026-09-01	2027-01-20
3973	1	2026-09-01	2027-01-20
3974	2	2026-09-01	2027-01-20
3975	1	2026-09-01	2027-01-20
3976	2	2026-09-01	2027-01-20
3977	1	2026-09-01	2027-01-20
3978	2	2026-09-01	2027-01-20
3979	1	2026-09-01	2027-01-20
3980	2	2026-09-01	2027-01-20
3981	1	2026-09-01	2027-01-20
3982	2	2026-09-01	2027-01-20
3983	1	2026-09-01	2027-01-20
3984	2	2026-09-01	2027-01-20
3985	1	2026-09-01	2027-01-20
3986	2	2026-09-01	2027-01-20
3987	1	2026-09-01	2027-01-20
3988	2	2026-09-01	2027-01-20
3989	1	2026-09-01	2027-01-20
3990	2	2026-09-01	2027-01-20
3991	1	2026-09-01	2027-01-20
3992	2	2026-09-01	2027-01-20
3993	1	2026-09-01	2027-01-20
3994	2	2026-09-01	2027-01-20
3995	1	2026-09-01	2027-01-20
3996	2	2026-09-01	2027-01-20
3997	1	2026-09-01	2027-01-20
3998	2	2026-09-01	2027-01-20
3999	1	2026-09-01	2027-01-20
4000	2	2026-09-01	2027-01-20
4001	1	2026-09-01	2027-01-20
4002	2	2026-09-01	2027-01-20
4003	1	2026-09-01	2027-01-20
4004	2	2026-09-01	2027-01-20
4005	1	2026-09-01	2027-01-20
4006	2	2026-09-01	2027-01-20
4007	1	2026-09-01	2027-01-20
4008	2	2026-09-01	2027-01-20
4009	1	2026-09-01	2027-01-20
4010	2	2026-09-01	2027-01-20
4011	1	2026-09-01	2027-01-20
4012	2	2026-09-01	2027-01-20
4013	1	2026-09-01	2027-01-20
4014	2	2026-09-01	2027-01-20
4015	1	2026-09-01	2027-01-20
4016	2	2026-09-01	2027-01-20
4017	1	2026-09-01	2027-01-20
4018	2	2026-09-01	2027-01-20
4019	1	2026-09-01	2027-01-20
4020	2	2026-09-01	2027-01-20
4021	1	2026-09-01	2027-01-20
4022	2	2026-09-01	2027-01-20
4023	1	2026-09-01	2027-01-20
4024	2	2026-09-01	2027-01-20
4025	1	2026-09-01	2027-01-20
4026	2	2026-09-01	2027-01-20
4027	1	2026-09-01	2027-01-20
4028	2	2026-09-01	2027-01-20
4029	1	2026-09-01	2027-01-20
4030	2	2026-09-01	2027-01-20
4031	1	2026-09-01	2027-01-20
4032	2	2026-09-01	2027-01-20
4033	1	2026-09-01	2027-01-20
4034	2	2026-09-01	2027-01-20
4035	1	2026-09-01	2027-01-20
4036	2	2026-09-01	2027-01-20
4037	1	2026-09-01	2027-01-20
4038	2	2026-09-01	2027-01-20
4039	1	2026-09-01	2027-01-20
4040	2	2026-09-01	2027-01-20
4041	1	2026-09-01	2027-01-20
4042	2	2026-09-01	2027-01-20
4043	1	2026-09-01	2027-01-20
4044	2	2026-09-01	2027-01-20
4045	1	2026-09-01	2027-01-20
4046	2	2026-09-01	2027-01-20
4047	1	2026-09-01	2027-01-20
4048	2	2026-09-01	2027-01-20
4049	1	2026-09-01	2027-01-20
4050	2	2026-09-01	2027-01-20
4051	1	2026-09-01	2027-01-20
4052	2	2026-09-01	2027-01-20
4053	1	2026-09-01	2027-01-20
4054	2	2026-09-01	2027-01-20
4055	1	2026-09-01	2027-01-20
4056	2	2026-09-01	2027-01-20
4057	1	2026-09-01	2027-01-20
4058	2	2026-09-01	2027-01-20
4059	1	2026-09-01	2027-01-20
4060	2	2026-09-01	2027-01-20
4061	1	2026-09-01	2027-01-20
4062	2	2026-09-01	2027-01-20
4063	1	2026-09-01	2027-01-20
4064	2	2026-09-01	2027-01-20
4065	1	2026-09-01	2027-01-20
4066	2	2026-09-01	2027-01-20
4067	1	2026-09-01	2027-01-20
4068	2	2026-09-01	2027-01-20
4069	1	2026-09-01	2027-01-20
4070	2	2026-09-01	2027-01-20
4071	1	2026-09-01	2027-01-20
4072	2	2026-09-01	2027-01-20
4073	1	2026-09-01	2027-01-20
4074	2	2026-09-01	2027-01-20
4075	1	2026-09-01	2027-01-20
4076	2	2026-09-01	2027-01-20
4077	1	2026-09-01	2027-01-20
4078	2	2026-09-01	2027-01-20
4079	1	2026-09-01	2027-01-20
4080	2	2026-09-01	2027-01-20
4081	1	2026-09-01	2027-01-20
4082	2	2026-09-01	2027-01-20
4083	1	2026-09-01	2027-01-20
4084	2	2026-09-01	2027-01-20
4085	1	2026-09-01	2027-01-20
4086	2	2026-09-01	2027-01-20
4087	1	2026-09-01	2027-01-20
4088	2	2026-09-01	2027-01-20
4089	1	2026-09-01	2027-01-20
4090	2	2026-09-01	2027-01-20
4091	1	2026-09-01	2027-01-20
4092	2	2026-09-01	2027-01-20
4093	1	2026-09-01	2027-01-20
4094	2	2026-09-01	2027-01-20
4095	1	2026-09-01	2027-01-20
4096	2	2026-09-01	2027-01-20
4097	1	2026-09-01	2027-01-20
4098	2	2026-09-01	2027-01-20
4099	1	2026-09-01	2027-01-20
4100	2	2026-09-01	2027-01-20
4101	1	2026-09-01	2027-01-20
4102	2	2026-09-01	2027-01-20
4103	1	2026-09-01	2027-01-20
4104	2	2026-09-01	2027-01-20
4105	1	2026-09-01	2027-01-20
4106	2	2026-09-01	2027-01-20
4107	1	2026-09-01	2027-01-20
4108	2	2026-09-01	2027-01-20
4109	1	2026-09-01	2027-01-20
4110	2	2026-09-01	2027-01-20
4111	1	2026-09-01	2027-01-20
4112	2	2026-09-01	2027-01-20
4113	1	2026-09-01	2027-01-20
4114	2	2026-09-01	2027-01-20
4115	1	2026-09-01	2027-01-20
4116	2	2026-09-01	2027-01-20
4117	1	2026-09-01	2027-01-20
4118	2	2026-09-01	2027-01-20
4119	1	2026-09-01	2027-01-20
4120	2	2026-09-01	2027-01-20
4121	1	2026-09-01	2027-01-20
4122	2	2026-09-01	2027-01-20
4123	1	2026-09-01	2027-01-20
4124	2	2026-09-01	2027-01-20
4125	1	2026-09-01	2027-01-20
4126	2	2026-09-01	2027-01-20
4127	1	2026-09-01	2027-01-20
4128	2	2026-09-01	2027-01-20
4129	1	2026-09-01	2027-01-20
4130	2	2026-09-01	2027-01-20
4131	1	2026-09-01	2027-01-20
4132	2	2026-09-01	2027-01-20
4133	1	2026-09-01	2027-01-20
4134	2	2026-09-01	2027-01-20
4135	1	2026-09-01	2027-01-20
4136	2	2026-09-01	2027-01-20
4137	1	2026-09-01	2027-01-20
4138	2	2026-09-01	2027-01-20
4139	1	2026-09-01	2027-01-20
4140	2	2026-09-01	2027-01-20
4141	1	2026-09-01	2027-01-20
4142	2	2026-09-01	2027-01-20
4143	1	2026-09-01	2027-01-20
4144	2	2026-09-01	2027-01-20
4145	1	2026-09-01	2027-01-20
4146	2	2026-09-01	2027-01-20
4147	1	2026-09-01	2027-01-20
4148	2	2026-09-01	2027-01-20
4149	1	2026-09-01	2027-01-20
4150	2	2026-09-01	2027-01-20
4151	1	2026-09-01	2027-01-20
4152	2	2026-09-01	2027-01-20
4153	1	2026-09-01	2027-01-20
4154	2	2026-09-01	2027-01-20
4155	1	2026-09-01	2027-01-20
4156	2	2026-09-01	2027-01-20
4157	1	2026-09-01	2027-01-20
4158	2	2026-09-01	2027-01-20
4159	1	2026-09-01	2027-01-20
4160	2	2026-09-01	2027-01-20
4161	1	2026-09-01	2027-01-20
4162	2	2026-09-01	2027-01-20
4163	1	2026-09-01	2027-01-20
4164	2	2026-09-01	2027-01-20
4165	1	2026-09-01	2027-01-20
4166	2	2026-09-01	2027-01-20
4167	1	2026-09-01	2027-01-20
4168	2	2026-09-01	2027-01-20
4169	1	2026-09-01	2027-01-20
4170	2	2026-09-01	2027-01-20
4171	1	2026-09-01	2027-01-20
4172	2	2026-09-01	2027-01-20
4173	1	2026-09-01	2027-01-20
4174	2	2026-09-01	2027-01-20
4175	1	2026-09-01	2027-01-20
4176	2	2026-09-01	2027-01-20
4177	1	2026-09-01	2027-01-20
4178	2	2026-09-01	2027-01-20
4179	1	2026-09-01	2027-01-20
4180	2	2026-09-01	2027-01-20
4181	1	2026-09-01	2027-01-20
4182	2	2026-09-01	2027-01-20
4183	1	2026-09-01	2027-01-20
4184	2	2026-09-01	2027-01-20
4185	1	2026-09-01	2027-01-20
4186	2	2026-09-01	2027-01-20
4187	1	2026-09-01	2027-01-20
4188	2	2026-09-01	2027-01-20
4189	1	2026-09-01	2027-01-20
4190	2	2026-09-01	2027-01-20
4191	1	2026-09-01	2027-01-20
4192	2	2026-09-01	2027-01-20
4193	1	2026-09-01	2027-01-20
4194	2	2026-09-01	2027-01-20
4195	1	2026-09-01	2027-01-20
4196	2	2026-09-01	2027-01-20
4197	1	2026-09-01	2027-01-20
4198	2	2026-09-01	2027-01-20
4199	1	2026-09-01	2027-01-20
4200	2	2026-09-01	2027-01-20
4201	1	2026-09-01	2027-01-20
4202	2	2026-09-01	2027-01-20
4203	1	2026-09-01	2027-01-20
4204	2	2026-09-01	2027-01-20
4205	1	2026-09-01	2027-01-20
4206	2	2026-09-01	2027-01-20
4207	1	2026-09-01	2027-01-20
4208	2	2026-09-01	2027-01-20
4209	1	2026-09-01	2027-01-20
4210	2	2026-09-01	2027-01-20
4211	1	2026-09-01	2027-01-20
4212	2	2026-09-01	2027-01-20
4213	1	2026-09-01	2027-01-20
4214	2	2026-09-01	2027-01-20
4215	1	2026-09-01	2027-01-20
4216	2	2026-09-01	2027-01-20
4217	1	2026-09-01	2027-01-20
4218	2	2026-09-01	2027-01-20
4219	1	2026-09-01	2027-01-20
4220	2	2026-09-01	2027-01-20
4221	1	2026-09-01	2027-01-20
4222	2	2026-09-01	2027-01-20
4223	1	2026-09-01	2027-01-20
4224	2	2026-09-01	2027-01-20
4225	1	2026-09-01	2027-01-20
4226	2	2026-09-01	2027-01-20
4227	1	2026-09-01	2027-01-20
4228	2	2026-09-01	2027-01-20
4229	1	2026-09-01	2027-01-20
4230	2	2026-09-01	2027-01-20
4231	1	2026-09-01	2027-01-20
4232	2	2026-09-01	2027-01-20
4233	1	2026-09-01	2027-01-20
4234	2	2026-09-01	2027-01-20
4235	1	2026-09-01	2027-01-20
4236	2	2026-09-01	2027-01-20
4237	1	2026-09-01	2027-01-20
4238	2	2026-09-01	2027-01-20
4239	1	2026-09-01	2027-01-20
4240	2	2026-09-01	2027-01-20
4241	1	2026-09-01	2027-01-20
4242	2	2026-09-01	2027-01-20
4243	1	2026-09-01	2027-01-20
4244	2	2026-09-01	2027-01-20
4245	1	2026-09-01	2027-01-20
4246	2	2026-09-01	2027-01-20
4247	1	2026-09-01	2027-01-20
4248	2	2026-09-01	2027-01-20
4249	1	2026-09-01	2027-01-20
4250	2	2026-09-01	2027-01-20
4251	1	2026-09-01	2027-01-20
4252	2	2026-09-01	2027-01-20
4253	1	2026-09-01	2027-01-20
4254	2	2026-09-01	2027-01-20
4255	1	2026-09-01	2027-01-20
4256	2	2026-09-01	2027-01-20
4257	1	2026-09-01	2027-01-20
4258	2	2026-09-01	2027-01-20
4259	1	2026-09-01	2027-01-20
4260	2	2026-09-01	2027-01-20
4261	1	2026-09-01	2027-01-20
4262	2	2026-09-01	2027-01-20
4263	1	2026-09-01	2027-01-20
4264	2	2026-09-01	2027-01-20
4265	1	2026-09-01	2027-01-20
4266	2	2026-09-01	2027-01-20
4267	1	2026-09-01	2027-01-20
4268	2	2026-09-01	2027-01-20
4269	1	2026-09-01	2027-01-20
4270	2	2026-09-01	2027-01-20
4271	1	2026-09-01	2027-01-20
4272	2	2026-09-01	2027-01-20
4273	1	2026-09-01	2027-01-20
4274	2	2026-09-01	2027-01-20
4275	1	2026-09-01	2027-01-20
4276	2	2026-09-01	2027-01-20
4277	1	2026-09-01	2027-01-20
4278	2	2026-09-01	2027-01-20
4279	1	2026-09-01	2027-01-20
4280	2	2026-09-01	2027-01-20
4281	1	2026-09-01	2027-01-20
4282	2	2026-09-01	2027-01-20
4283	1	2026-09-01	2027-01-20
4284	2	2026-09-01	2027-01-20
4285	1	2026-09-01	2027-01-20
4286	2	2026-09-01	2027-01-20
4287	1	2026-09-01	2027-01-20
4288	2	2026-09-01	2027-01-20
4289	1	2026-09-01	2027-01-20
4290	2	2026-09-01	2027-01-20
4291	1	2026-09-01	2027-01-20
4292	2	2026-09-01	2027-01-20
4293	1	2026-09-01	2027-01-20
4294	2	2026-09-01	2027-01-20
4295	1	2026-09-01	2027-01-20
4296	2	2026-09-01	2027-01-20
4297	1	2026-09-01	2027-01-20
4298	2	2026-09-01	2027-01-20
4299	1	2026-09-01	2027-01-20
4300	2	2026-09-01	2027-01-20
4301	1	2026-09-01	2027-01-20
4302	2	2026-09-01	2027-01-20
4303	1	2026-09-01	2027-01-20
4304	2	2026-09-01	2027-01-20
4305	1	2026-09-01	2027-01-20
4306	2	2026-09-01	2027-01-20
4307	1	2026-09-01	2027-01-20
4308	2	2026-09-01	2027-01-20
4309	1	2026-09-01	2027-01-20
4310	2	2026-09-01	2027-01-20
4311	1	2026-09-01	2027-01-20
4312	2	2026-09-01	2027-01-20
4313	1	2026-09-01	2027-01-20
4314	2	2026-09-01	2027-01-20
4315	1	2026-09-01	2027-01-20
4316	2	2026-09-01	2027-01-20
4317	1	2026-09-01	2027-01-20
4318	2	2026-09-01	2027-01-20
4319	1	2026-09-01	2027-01-20
4320	2	2026-09-01	2027-01-20
4321	1	2026-09-01	2027-01-20
4322	2	2026-09-01	2027-01-20
4323	1	2026-09-01	2027-01-20
4324	2	2026-09-01	2027-01-20
4325	1	2026-09-01	2027-01-20
4326	2	2026-09-01	2027-01-20
4327	1	2026-09-01	2027-01-20
4328	2	2026-09-01	2027-01-20
4329	1	2026-09-01	2027-01-20
4330	2	2026-09-01	2027-01-20
4331	1	2026-09-01	2027-01-20
4332	2	2026-09-01	2027-01-20
4333	1	2026-09-01	2027-01-20
4334	2	2026-09-01	2027-01-20
4335	1	2026-09-01	2027-01-20
4336	2	2026-09-01	2027-01-20
4337	1	2026-09-01	2027-01-20
4338	2	2026-09-01	2027-01-20
4339	1	2026-09-01	2027-01-20
4340	2	2026-09-01	2027-01-20
4341	1	2026-09-01	2027-01-20
4342	2	2026-09-01	2027-01-20
4343	1	2026-09-01	2027-01-20
4344	2	2026-09-01	2027-01-20
4345	1	2026-09-01	2027-01-20
4346	2	2026-09-01	2027-01-20
4347	1	2026-09-01	2027-01-20
4348	2	2026-09-01	2027-01-20
4349	1	2026-09-01	2027-01-20
4350	2	2026-09-01	2027-01-20
4351	1	2026-09-01	2027-01-20
4352	2	2026-09-01	2027-01-20
4353	1	2026-09-01	2027-01-20
4354	2	2026-09-01	2027-01-20
4355	1	2026-09-01	2027-01-20
4356	2	2026-09-01	2027-01-20
4357	1	2026-09-01	2027-01-20
4358	2	2026-09-01	2027-01-20
4359	1	2026-09-01	2027-01-20
4360	2	2026-09-01	2027-01-20
4361	1	2026-09-01	2027-01-20
4362	2	2026-09-01	2027-01-20
4363	1	2026-09-01	2027-01-20
4364	2	2026-09-01	2027-01-20
4365	1	2026-09-01	2027-01-20
4366	2	2026-09-01	2027-01-20
4367	1	2026-09-01	2027-01-20
4368	2	2026-09-01	2027-01-20
4369	1	2026-09-01	2027-01-20
4370	2	2026-09-01	2027-01-20
4371	1	2026-09-01	2027-01-20
4372	2	2026-09-01	2027-01-20
4373	1	2026-09-01	2027-01-20
4374	2	2026-09-01	2027-01-20
4375	1	2026-09-01	2027-01-20
4376	2	2026-09-01	2027-01-20
4377	1	2026-09-01	2027-01-20
4378	2	2026-09-01	2027-01-20
4379	1	2026-09-01	2027-01-20
4380	2	2026-09-01	2027-01-20
4381	1	2026-09-01	2027-01-20
4382	2	2026-09-01	2027-01-20
4383	1	2026-09-01	2027-01-20
4384	2	2026-09-01	2027-01-20
4385	1	2026-09-01	2027-01-20
4386	2	2026-09-01	2027-01-20
4387	1	2026-09-01	2027-01-20
4388	2	2026-09-01	2027-01-20
4389	1	2026-09-01	2027-01-20
4390	2	2026-09-01	2027-01-20
4391	1	2026-09-01	2027-01-20
4392	2	2026-09-01	2027-01-20
4393	1	2026-09-01	2027-01-20
4394	2	2026-09-01	2027-01-20
4395	1	2026-09-01	2027-01-20
4396	2	2026-09-01	2027-01-20
4397	1	2026-09-01	2027-01-20
4398	2	2026-09-01	2027-01-20
4399	1	2026-09-01	2027-01-20
4400	2	2026-09-01	2027-01-20
4401	1	2026-09-01	2027-01-20
4402	2	2026-09-01	2027-01-20
4403	1	2026-09-01	2027-01-20
4404	2	2026-09-01	2027-01-20
4405	1	2026-09-01	2027-01-20
4406	2	2026-09-01	2027-01-20
4407	1	2026-09-01	2027-01-20
4408	2	2026-09-01	2027-01-20
4409	1	2026-09-01	2027-01-20
4410	2	2026-09-01	2027-01-20
4411	1	2026-09-01	2027-01-20
4412	2	2026-09-01	2027-01-20
4413	1	2026-09-01	2027-01-20
4414	2	2026-09-01	2027-01-20
4415	1	2026-09-01	2027-01-20
4416	2	2026-09-01	2027-01-20
4417	1	2026-09-01	2027-01-20
4418	2	2026-09-01	2027-01-20
4419	1	2026-09-01	2027-01-20
4420	2	2026-09-01	2027-01-20
4421	1	2026-09-01	2027-01-20
4422	2	2026-09-01	2027-01-20
4423	1	2026-09-01	2027-01-20
4424	2	2026-09-01	2027-01-20
4425	1	2026-09-01	2027-01-20
4426	2	2026-09-01	2027-01-20
4427	1	2026-09-01	2027-01-20
4428	2	2026-09-01	2027-01-20
4429	1	2026-09-01	2027-01-20
4430	2	2026-09-01	2027-01-20
4431	1	2026-09-01	2027-01-20
4432	2	2026-09-01	2027-01-20
4433	1	2026-09-01	2027-01-20
4434	2	2026-09-01	2027-01-20
4435	1	2026-09-01	2027-01-20
4436	2	2026-09-01	2027-01-20
4437	1	2026-09-01	2027-01-20
4438	2	2026-09-01	2027-01-20
4439	1	2026-09-01	2027-01-20
4440	2	2026-09-01	2027-01-20
4441	1	2026-09-01	2027-01-20
4442	2	2026-09-01	2027-01-20
4443	1	2026-09-01	2027-01-20
4444	2	2026-09-01	2027-01-20
4445	1	2026-09-01	2027-01-20
4446	2	2026-09-01	2027-01-20
4447	1	2026-09-01	2027-01-20
4448	2	2026-09-01	2027-01-20
4449	1	2026-09-01	2027-01-20
4450	2	2026-09-01	2027-01-20
4451	1	2026-09-01	2027-01-20
4452	2	2026-09-01	2027-01-20
4453	1	2026-09-01	2027-01-20
4454	2	2026-09-01	2027-01-20
4455	1	2026-09-01	2027-01-20
4456	2	2026-09-01	2027-01-20
4457	1	2026-09-01	2027-01-20
4458	2	2026-09-01	2027-01-20
4459	1	2026-09-01	2027-01-20
4460	2	2026-09-01	2027-01-20
4461	1	2026-09-01	2027-01-20
4462	2	2026-09-01	2027-01-20
4463	1	2026-09-01	2027-01-20
4464	2	2026-09-01	2027-01-20
4465	1	2026-09-01	2027-01-20
4466	2	2026-09-01	2027-01-20
4467	1	2026-09-01	2027-01-20
4468	2	2026-09-01	2027-01-20
4469	1	2026-09-01	2027-01-20
4470	2	2026-09-01	2027-01-20
4471	1	2026-09-01	2027-01-20
4472	2	2026-09-01	2027-01-20
4473	1	2026-09-01	2027-01-20
4474	2	2026-09-01	2027-01-20
4475	1	2026-09-01	2027-01-20
4476	2	2026-09-01	2027-01-20
4477	1	2026-09-01	2027-01-20
4478	2	2026-09-01	2027-01-20
4479	1	2026-09-01	2027-01-20
4480	2	2026-09-01	2027-01-20
4481	1	2026-09-01	2027-01-20
4482	2	2026-09-01	2027-01-20
4483	1	2026-09-01	2027-01-20
4484	2	2026-09-01	2027-01-20
4485	1	2026-09-01	2027-01-20
4486	2	2026-09-01	2027-01-20
4487	1	2026-09-01	2027-01-20
4488	2	2026-09-01	2027-01-20
4489	1	2026-09-01	2027-01-20
4490	2	2026-09-01	2027-01-20
4491	1	2026-09-01	2027-01-20
4492	2	2026-09-01	2027-01-20
4493	1	2026-09-01	2027-01-20
4494	2	2026-09-01	2027-01-20
4495	1	2026-09-01	2027-01-20
4496	2	2026-09-01	2027-01-20
4497	1	2026-09-01	2027-01-20
4498	2	2026-09-01	2027-01-20
4499	1	2026-09-01	2027-01-20
4500	2	2026-09-01	2027-01-20
4501	1	2026-09-01	2027-01-20
4502	2	2026-09-01	2027-01-20
4503	1	2026-09-01	2027-01-20
4504	2	2026-09-01	2027-01-20
4505	1	2026-09-01	2027-01-20
4506	2	2026-09-01	2027-01-20
4507	1	2026-09-01	2027-01-20
4508	2	2026-09-01	2027-01-20
4509	1	2026-09-01	2027-01-20
4510	2	2026-09-01	2027-01-20
4511	1	2026-09-01	2027-01-20
4512	2	2026-09-01	2027-01-20
4513	1	2026-09-01	2027-01-20
4514	2	2026-09-01	2027-01-20
4515	1	2026-09-01	2027-01-20
4516	2	2026-09-01	2027-01-20
4517	1	2026-09-01	2027-01-20
4518	2	2026-09-01	2027-01-20
4519	1	2026-09-01	2027-01-20
4520	2	2026-09-01	2027-01-20
4521	1	2026-09-01	2027-01-20
4522	2	2026-09-01	2027-01-20
4523	1	2026-09-01	2027-01-20
4524	2	2026-09-01	2027-01-20
4525	1	2026-09-01	2027-01-20
4526	2	2026-09-01	2027-01-20
4527	1	2026-09-01	2027-01-20
4528	2	2026-09-01	2027-01-20
4529	1	2026-09-01	2027-01-20
4530	2	2026-09-01	2027-01-20
4531	1	2026-09-01	2027-01-20
4532	2	2026-09-01	2027-01-20
4533	1	2026-09-01	2027-01-20
4534	2	2026-09-01	2027-01-20
4535	1	2026-09-01	2027-01-20
4536	2	2026-09-01	2027-01-20
4537	1	2026-09-01	2027-01-20
4538	2	2026-09-01	2027-01-20
4539	1	2026-09-01	2027-01-20
4540	2	2026-09-01	2027-01-20
4541	1	2026-09-01	2027-01-20
4542	2	2026-09-01	2027-01-20
4543	1	2026-09-01	2027-01-20
4544	2	2026-09-01	2027-01-20
4545	1	2026-09-01	2027-01-20
4546	2	2026-09-01	2027-01-20
4547	1	2026-09-01	2027-01-20
4548	2	2026-09-01	2027-01-20
4549	1	2026-09-01	2027-01-20
4550	2	2026-09-01	2027-01-20
4551	1	2026-09-01	2027-01-20
4552	2	2026-09-01	2027-01-20
4553	1	2026-09-01	2027-01-20
4554	2	2026-09-01	2027-01-20
4555	1	2026-09-01	2027-01-20
4556	2	2026-09-01	2027-01-20
4557	1	2026-09-01	2027-01-20
4558	2	2026-09-01	2027-01-20
4559	1	2026-09-01	2027-01-20
4560	2	2026-09-01	2027-01-20
4561	1	2026-09-01	2027-01-20
4562	2	2026-09-01	2027-01-20
4563	1	2026-09-01	2027-01-20
4564	2	2026-09-01	2027-01-20
4565	1	2026-09-01	2027-01-20
4566	2	2026-09-01	2027-01-20
4567	1	2026-09-01	2027-01-20
4568	2	2026-09-01	2027-01-20
4569	1	2026-09-01	2027-01-20
4570	2	2026-09-01	2027-01-20
4571	1	2026-09-01	2027-01-20
4572	2	2026-09-01	2027-01-20
4573	1	2026-09-01	2027-01-20
4574	2	2026-09-01	2027-01-20
4575	1	2026-09-01	2027-01-20
4576	2	2026-09-01	2027-01-20
4577	1	2026-09-01	2027-01-20
4578	2	2026-09-01	2027-01-20
4579	1	2026-09-01	2027-01-20
4580	2	2026-09-01	2027-01-20
4581	1	2026-09-01	2027-01-20
4582	2	2026-09-01	2027-01-20
4583	1	2026-09-01	2027-01-20
4584	2	2026-09-01	2027-01-20
4585	1	2026-09-01	2027-01-20
4586	2	2026-09-01	2027-01-20
4587	1	2026-09-01	2027-01-20
4588	2	2026-09-01	2027-01-20
4589	1	2026-09-01	2027-01-20
4590	2	2026-09-01	2027-01-20
4591	1	2026-09-01	2027-01-20
4592	2	2026-09-01	2027-01-20
4593	1	2026-09-01	2027-01-20
4594	2	2026-09-01	2027-01-20
4595	1	2026-09-01	2027-01-20
4596	2	2026-09-01	2027-01-20
4597	1	2026-09-01	2027-01-20
4598	2	2026-09-01	2027-01-20
4599	1	2026-09-01	2027-01-20
4600	2	2026-09-01	2027-01-20
4601	1	2026-09-01	2027-01-20
4602	2	2026-09-01	2027-01-20
4603	1	2026-09-01	2027-01-20
4604	2	2026-09-01	2027-01-20
4605	1	2026-09-01	2027-01-20
4606	2	2026-09-01	2027-01-20
4607	1	2026-09-01	2027-01-20
4608	2	2026-09-01	2027-01-20
4609	1	2026-09-01	2027-01-20
4610	2	2026-09-01	2027-01-20
4611	1	2026-09-01	2027-01-20
4612	2	2026-09-01	2027-01-20
4613	1	2026-09-01	2027-01-20
4614	2	2026-09-01	2027-01-20
4615	1	2026-09-01	2027-01-20
4616	2	2026-09-01	2027-01-20
4617	1	2026-09-01	2027-01-20
4618	2	2026-09-01	2027-01-20
4619	1	2026-09-01	2027-01-20
4620	2	2026-09-01	2027-01-20
4621	1	2026-09-01	2027-01-20
4622	2	2026-09-01	2027-01-20
4623	1	2026-09-01	2027-01-20
4624	2	2026-09-01	2027-01-20
4625	1	2026-09-01	2027-01-20
4626	2	2026-09-01	2027-01-20
4627	1	2026-09-01	2027-01-20
4628	2	2026-09-01	2027-01-20
4629	1	2026-09-01	2027-01-20
4630	2	2026-09-01	2027-01-20
4631	1	2026-09-01	2027-01-20
4632	2	2026-09-01	2027-01-20
4633	1	2026-09-01	2027-01-20
4634	2	2026-09-01	2027-01-20
4635	1	2026-09-01	2027-01-20
4636	2	2026-09-01	2027-01-20
4637	1	2026-09-01	2027-01-20
4638	2	2026-09-01	2027-01-20
4639	1	2026-09-01	2027-01-20
4640	2	2026-09-01	2027-01-20
4641	1	2026-09-01	2027-01-20
4642	2	2026-09-01	2027-01-20
4643	1	2026-09-01	2027-01-20
4644	2	2026-09-01	2027-01-20
4645	1	2026-09-01	2027-01-20
4646	2	2026-09-01	2027-01-20
4647	1	2026-09-01	2027-01-20
4648	2	2026-09-01	2027-01-20
4649	1	2026-09-01	2027-01-20
4650	2	2026-09-01	2027-01-20
4651	1	2026-09-01	2027-01-20
4652	2	2026-09-01	2027-01-20
4653	1	2026-09-01	2027-01-20
4654	2	2026-09-01	2027-01-20
4655	1	2026-09-01	2027-01-20
4656	2	2026-09-01	2027-01-20
4657	1	2026-09-01	2027-01-20
4658	2	2026-09-01	2027-01-20
4659	1	2026-09-01	2027-01-20
4660	2	2026-09-01	2027-01-20
4661	1	2026-09-01	2027-01-20
4662	2	2026-09-01	2027-01-20
4663	1	2026-09-01	2027-01-20
4664	2	2026-09-01	2027-01-20
4665	1	2026-09-01	2027-01-20
4666	2	2026-09-01	2027-01-20
4667	1	2026-09-01	2027-01-20
4668	2	2026-09-01	2027-01-20
4669	1	2026-09-01	2027-01-20
4670	2	2026-09-01	2027-01-20
4671	1	2026-09-01	2027-01-20
4672	2	2026-09-01	2027-01-20
4673	1	2026-09-01	2027-01-20
4674	2	2026-09-01	2027-01-20
4675	1	2026-09-01	2027-01-20
4676	2	2026-09-01	2027-01-20
4677	1	2026-09-01	2027-01-20
4678	2	2026-09-01	2027-01-20
4679	1	2026-09-01	2027-01-20
4680	2	2026-09-01	2027-01-20
4681	1	2026-09-01	2027-01-20
4682	2	2026-09-01	2027-01-20
4683	1	2026-09-01	2027-01-20
4684	2	2026-09-01	2027-01-20
4685	1	2026-09-01	2027-01-20
4686	2	2026-09-01	2027-01-20
4687	1	2026-09-01	2027-01-20
4688	2	2026-09-01	2027-01-20
4689	1	2026-09-01	2027-01-20
4690	2	2026-09-01	2027-01-20
4691	1	2026-09-01	2027-01-20
4692	2	2026-09-01	2027-01-20
4693	1	2026-09-01	2027-01-20
4694	2	2026-09-01	2027-01-20
4695	1	2026-09-01	2027-01-20
4696	2	2026-09-01	2027-01-20
4697	1	2026-09-01	2027-01-20
4698	2	2026-09-01	2027-01-20
4699	1	2026-09-01	2027-01-20
4700	2	2026-09-01	2027-01-20
4701	1	2026-09-01	2027-01-20
4702	2	2026-09-01	2027-01-20
4703	1	2026-09-01	2027-01-20
4704	2	2026-09-01	2027-01-20
4705	1	2026-09-01	2027-01-20
4706	2	2026-09-01	2027-01-20
4707	1	2026-09-01	2027-01-20
4708	2	2026-09-01	2027-01-20
4709	1	2026-09-01	2027-01-20
4710	2	2026-09-01	2027-01-20
4711	1	2026-09-01	2027-01-20
4712	2	2026-09-01	2027-01-20
4713	1	2026-09-01	2027-01-20
4714	2	2026-09-01	2027-01-20
4715	1	2026-09-01	2027-01-20
4716	2	2026-09-01	2027-01-20
4717	1	2026-09-01	2027-01-20
4718	2	2026-09-01	2027-01-20
4719	1	2026-09-01	2027-01-20
4720	2	2026-09-01	2027-01-20
4721	1	2026-09-01	2027-01-20
4722	2	2026-09-01	2027-01-20
4723	1	2026-09-01	2027-01-20
4724	2	2026-09-01	2027-01-20
4725	1	2026-09-01	2027-01-20
4726	2	2026-09-01	2027-01-20
4727	1	2026-09-01	2027-01-20
4728	2	2026-09-01	2027-01-20
4729	1	2026-09-01	2027-01-20
4730	2	2026-09-01	2027-01-20
4731	1	2026-09-01	2027-01-20
4732	2	2026-09-01	2027-01-20
4733	1	2026-09-01	2027-01-20
4734	2	2026-09-01	2027-01-20
4735	1	2026-09-01	2027-01-20
4736	2	2026-09-01	2027-01-20
4737	1	2026-09-01	2027-01-20
4738	2	2026-09-01	2027-01-20
4739	1	2026-09-01	2027-01-20
4740	2	2026-09-01	2027-01-20
4741	1	2026-09-01	2027-01-20
4742	2	2026-09-01	2027-01-20
4743	1	2026-09-01	2027-01-20
4744	2	2026-09-01	2027-01-20
4745	1	2026-09-01	2027-01-20
4746	2	2026-09-01	2027-01-20
4747	1	2026-09-01	2027-01-20
4748	2	2026-09-01	2027-01-20
4749	1	2026-09-01	2027-01-20
4750	2	2026-09-01	2027-01-20
4751	1	2026-09-01	2027-01-20
4752	2	2026-09-01	2027-01-20
4753	1	2026-09-01	2027-01-20
4754	2	2026-09-01	2027-01-20
4755	1	2026-09-01	2027-01-20
4756	2	2026-09-01	2027-01-20
4757	1	2026-09-01	2027-01-20
4758	2	2026-09-01	2027-01-20
4759	1	2026-09-01	2027-01-20
4760	2	2026-09-01	2027-01-20
4761	1	2026-09-01	2027-01-20
4762	2	2026-09-01	2027-01-20
4763	1	2026-09-01	2027-01-20
4764	2	2026-09-01	2027-01-20
4765	1	2026-09-01	2027-01-20
4766	2	2026-09-01	2027-01-20
4767	1	2026-09-01	2027-01-20
4768	2	2026-09-01	2027-01-20
4769	1	2026-09-01	2027-01-20
4770	2	2026-09-01	2027-01-20
4771	1	2026-09-01	2027-01-20
4772	2	2026-09-01	2027-01-20
4773	1	2026-09-01	2027-01-20
4774	2	2026-09-01	2027-01-20
4775	1	2026-09-01	2027-01-20
4776	2	2026-09-01	2027-01-20
4777	1	2026-09-01	2027-01-20
4778	2	2026-09-01	2027-01-20
4779	1	2026-09-01	2027-01-20
4780	2	2026-09-01	2027-01-20
4781	1	2026-09-01	2027-01-20
4782	2	2026-09-01	2027-01-20
4783	1	2026-09-01	2027-01-20
4784	2	2026-09-01	2027-01-20
4785	1	2026-09-01	2027-01-20
4786	2	2026-09-01	2027-01-20
4787	1	2026-09-01	2027-01-20
4788	2	2026-09-01	2027-01-20
4789	1	2026-09-01	2027-01-20
4790	2	2026-09-01	2027-01-20
4791	1	2026-09-01	2027-01-20
4792	2	2026-09-01	2027-01-20
4793	1	2026-09-01	2027-01-20
4794	2	2026-09-01	2027-01-20
4795	1	2026-09-01	2027-01-20
4796	2	2026-09-01	2027-01-20
4797	1	2026-09-01	2027-01-20
4798	2	2026-09-01	2027-01-20
4799	1	2026-09-01	2027-01-20
4800	2	2026-09-01	2027-01-20
4801	1	2026-09-01	2027-01-20
4802	2	2026-09-01	2027-01-20
4803	1	2026-09-01	2027-01-20
4804	2	2026-09-01	2027-01-20
4805	1	2026-09-01	2027-01-20
4806	2	2026-09-01	2027-01-20
4807	1	2026-09-01	2027-01-20
4808	2	2026-09-01	2027-01-20
4809	1	2026-09-01	2027-01-20
4810	2	2026-09-01	2027-01-20
4811	1	2026-09-01	2027-01-20
4812	2	2026-09-01	2027-01-20
4813	1	2026-09-01	2027-01-20
4814	2	2026-09-01	2027-01-20
4815	1	2026-09-01	2027-01-20
4816	2	2026-09-01	2027-01-20
4817	1	2026-09-01	2027-01-20
4818	2	2026-09-01	2027-01-20
4819	1	2026-09-01	2027-01-20
4820	2	2026-09-01	2027-01-20
4821	1	2026-09-01	2027-01-20
4822	2	2026-09-01	2027-01-20
4823	1	2026-09-01	2027-01-20
4824	2	2026-09-01	2027-01-20
4825	1	2026-09-01	2027-01-20
4826	2	2026-09-01	2027-01-20
4827	1	2026-09-01	2027-01-20
4828	2	2026-09-01	2027-01-20
4829	1	2026-09-01	2027-01-20
4830	2	2026-09-01	2027-01-20
4831	1	2026-09-01	2027-01-20
4832	2	2026-09-01	2027-01-20
4833	1	2026-09-01	2027-01-20
4834	2	2026-09-01	2027-01-20
4835	1	2026-09-01	2027-01-20
4836	2	2026-09-01	2027-01-20
4837	1	2026-09-01	2027-01-20
4838	2	2026-09-01	2027-01-20
4839	1	2026-09-01	2027-01-20
4840	2	2026-09-01	2027-01-20
4841	1	2026-09-01	2027-01-20
4842	2	2026-09-01	2027-01-20
4843	1	2026-09-01	2027-01-20
4844	2	2026-09-01	2027-01-20
4845	1	2026-09-01	2027-01-20
4846	2	2026-09-01	2027-01-20
4847	1	2026-09-01	2027-01-20
4848	2	2026-09-01	2027-01-20
4849	1	2026-09-01	2027-01-20
4850	2	2026-09-01	2027-01-20
4851	1	2026-09-01	2027-01-20
4852	2	2026-09-01	2027-01-20
4853	1	2026-09-01	2027-01-20
4854	2	2026-09-01	2027-01-20
4855	1	2026-09-01	2027-01-20
4856	2	2026-09-01	2027-01-20
4857	1	2026-09-01	2027-01-20
4858	2	2026-09-01	2027-01-20
4859	1	2026-09-01	2027-01-20
4860	2	2026-09-01	2027-01-20
4861	1	2026-09-01	2027-01-20
4862	2	2026-09-01	2027-01-20
4863	1	2026-09-01	2027-01-20
4864	2	2026-09-01	2027-01-20
4865	1	2026-09-01	2027-01-20
4866	2	2026-09-01	2027-01-20
4867	1	2026-09-01	2027-01-20
4868	2	2026-09-01	2027-01-20
4869	1	2026-09-01	2027-01-20
4870	2	2026-09-01	2027-01-20
4871	1	2026-09-01	2027-01-20
4872	2	2026-09-01	2027-01-20
4873	1	2026-09-01	2027-01-20
4874	2	2026-09-01	2027-01-20
4875	1	2026-09-01	2027-01-20
4876	2	2026-09-01	2027-01-20
4877	1	2026-09-01	2027-01-20
4878	2	2026-09-01	2027-01-20
4879	1	2026-09-01	2027-01-20
4880	2	2026-09-01	2027-01-20
4881	1	2026-09-01	2027-01-20
4882	2	2026-09-01	2027-01-20
4883	1	2026-09-01	2027-01-20
4884	2	2026-09-01	2027-01-20
4885	1	2026-09-01	2027-01-20
4886	2	2026-09-01	2027-01-20
4887	1	2026-09-01	2027-01-20
4888	2	2026-09-01	2027-01-20
4889	1	2026-09-01	2027-01-20
4890	2	2026-09-01	2027-01-20
4891	1	2026-09-01	2027-01-20
4892	2	2026-09-01	2027-01-20
4893	1	2026-09-01	2027-01-20
4894	2	2026-09-01	2027-01-20
4895	1	2026-09-01	2027-01-20
4896	2	2026-09-01	2027-01-20
4897	1	2026-09-01	2027-01-20
4898	2	2026-09-01	2027-01-20
4899	1	2026-09-01	2027-01-20
4900	2	2026-09-01	2027-01-20
4901	1	2026-09-01	2027-01-20
4902	2	2026-09-01	2027-01-20
4903	1	2026-09-01	2027-01-20
4904	2	2026-09-01	2027-01-20
4905	1	2026-09-01	2027-01-20
4906	2	2026-09-01	2027-01-20
4907	1	2026-09-01	2027-01-20
4908	2	2026-09-01	2027-01-20
4909	1	2026-09-01	2027-01-20
4910	2	2026-09-01	2027-01-20
4911	1	2026-09-01	2027-01-20
4912	2	2026-09-01	2027-01-20
4913	1	2026-09-01	2027-01-20
4914	2	2026-09-01	2027-01-20
4915	1	2026-09-01	2027-01-20
4916	2	2026-09-01	2027-01-20
4917	1	2026-09-01	2027-01-20
4918	2	2026-09-01	2027-01-20
4919	1	2026-09-01	2027-01-20
4920	2	2026-09-01	2027-01-20
4921	1	2026-09-01	2027-01-20
4922	2	2026-09-01	2027-01-20
4923	1	2026-09-01	2027-01-20
4924	2	2026-09-01	2027-01-20
4925	1	2026-09-01	2027-01-20
4926	2	2026-09-01	2027-01-20
4927	1	2026-09-01	2027-01-20
4928	2	2026-09-01	2027-01-20
4929	1	2026-09-01	2027-01-20
4930	2	2026-09-01	2027-01-20
4931	1	2026-09-01	2027-01-20
4932	2	2026-09-01	2027-01-20
4933	1	2026-09-01	2027-01-20
4934	2	2026-09-01	2027-01-20
4935	1	2026-09-01	2027-01-20
4936	2	2026-09-01	2027-01-20
4937	1	2026-09-01	2027-01-20
4938	2	2026-09-01	2027-01-20
4939	1	2026-09-01	2027-01-20
4940	2	2026-09-01	2027-01-20
4941	1	2026-09-01	2027-01-20
4942	2	2026-09-01	2027-01-20
4943	1	2026-09-01	2027-01-20
4944	2	2026-09-01	2027-01-20
4945	1	2026-09-01	2027-01-20
4946	2	2026-09-01	2027-01-20
4947	1	2026-09-01	2027-01-20
4948	2	2026-09-01	2027-01-20
4949	1	2026-09-01	2027-01-20
4950	2	2026-09-01	2027-01-20
4951	1	2026-09-01	2027-01-20
4952	2	2026-09-01	2027-01-20
4953	1	2026-09-01	2027-01-20
4954	2	2026-09-01	2027-01-20
4955	1	2026-09-01	2027-01-20
4956	2	2026-09-01	2027-01-20
4957	1	2026-09-01	2027-01-20
4958	2	2026-09-01	2027-01-20
4959	1	2026-09-01	2027-01-20
4960	2	2026-09-01	2027-01-20
4961	1	2026-09-01	2027-01-20
4962	2	2026-09-01	2027-01-20
4963	1	2026-09-01	2027-01-20
4964	2	2026-09-01	2027-01-20
4965	1	2026-09-01	2027-01-20
4966	2	2026-09-01	2027-01-20
4967	1	2026-09-01	2027-01-20
4968	2	2026-09-01	2027-01-20
4969	1	2026-09-01	2027-01-20
4970	2	2026-09-01	2027-01-20
4971	1	2026-09-01	2027-01-20
4972	2	2026-09-01	2027-01-20
4973	1	2026-09-01	2027-01-20
4974	2	2026-09-01	2027-01-20
4975	1	2026-09-01	2027-01-20
4976	2	2026-09-01	2027-01-20
4977	1	2026-09-01	2027-01-20
4978	2	2026-09-01	2027-01-20
4979	1	2026-09-01	2027-01-20
4980	2	2026-09-01	2027-01-20
4981	1	2026-09-01	2027-01-20
4982	2	2026-09-01	2027-01-20
4983	1	2026-09-01	2027-01-20
4984	2	2026-09-01	2027-01-20
4985	1	2026-09-01	2027-01-20
4986	2	2026-09-01	2027-01-20
4987	1	2026-09-01	2027-01-20
4988	2	2026-09-01	2027-01-20
4989	1	2026-09-01	2027-01-20
4990	2	2026-09-01	2027-01-20
4991	1	2026-09-01	2027-01-20
4992	2	2026-09-01	2027-01-20
4993	1	2026-09-01	2027-01-20
4994	2	2026-09-01	2027-01-20
4995	1	2026-09-01	2027-01-20
4996	2	2026-09-01	2027-01-20
4997	1	2026-09-01	2027-01-20
4998	2	2026-09-01	2027-01-20
4999	1	2026-09-01	2027-01-20
5000	2	2026-09-01	2027-01-20
5001	1	2026-09-01	2027-01-20
5002	2	2026-09-01	2027-01-20
5003	1	2026-09-01	2027-01-20
5004	2	2026-09-01	2027-01-20
5005	1	2026-09-01	2027-01-20
5006	2	2026-09-01	2027-01-20
5007	1	2026-09-01	2027-01-20
5008	2	2026-09-01	2027-01-20
5009	1	2026-09-01	2027-01-20
5010	2	2026-09-01	2027-01-20
5011	1	2026-09-01	2027-01-20
5012	2	2026-09-01	2027-01-20
5013	1	2026-09-01	2027-01-20
5014	2	2026-09-01	2027-01-20
5015	1	2026-09-01	2027-01-20
5016	2	2026-09-01	2027-01-20
5017	1	2026-09-01	2027-01-20
5018	2	2026-09-01	2027-01-20
5019	1	2026-09-01	2027-01-20
5020	2	2026-09-01	2027-01-20
5021	1	2026-09-01	2027-01-20
5022	2	2026-09-01	2027-01-20
5023	1	2026-09-01	2027-01-20
5024	2	2026-09-01	2027-01-20
5025	1	2026-09-01	2027-01-20
5026	2	2026-09-01	2027-01-20
5027	1	2026-09-01	2027-01-20
5028	2	2026-09-01	2027-01-20
5029	1	2026-09-01	2027-01-20
5030	2	2026-09-01	2027-01-20
5031	1	2026-09-01	2027-01-20
5032	2	2026-09-01	2027-01-20
5033	1	2026-09-01	2027-01-20
5034	2	2026-09-01	2027-01-20
5035	1	2026-09-01	2027-01-20
5036	2	2026-09-01	2027-01-20
5037	1	2026-09-01	2027-01-20
5038	2	2026-09-01	2027-01-20
5039	1	2026-09-01	2027-01-20
5040	2	2026-09-01	2027-01-20
5041	1	2026-09-01	2027-01-20
5042	2	2026-09-01	2027-01-20
5043	1	2026-09-01	2027-01-20
5044	2	2026-09-01	2027-01-20
5045	1	2026-09-01	2027-01-20
5046	2	2026-09-01	2027-01-20
5047	1	2026-09-01	2027-01-20
5048	2	2026-09-01	2027-01-20
5049	1	2026-09-01	2027-01-20
5050	2	2026-09-01	2027-01-20
5051	1	2026-09-01	2027-01-20
5052	2	2026-09-01	2027-01-20
5053	1	2026-09-01	2027-01-20
5054	2	2026-09-01	2027-01-20
5055	1	2026-09-01	2027-01-20
5056	2	2026-09-01	2027-01-20
5057	1	2026-09-01	2027-01-20
5058	2	2026-09-01	2027-01-20
5059	1	2026-09-01	2027-01-20
5060	2	2026-09-01	2027-01-20
5061	1	2026-09-01	2027-01-20
5062	2	2026-09-01	2027-01-20
5063	1	2026-09-01	2027-01-20
5064	2	2026-09-01	2027-01-20
5065	1	2026-09-01	2027-01-20
5066	2	2026-09-01	2027-01-20
5067	1	2026-09-01	2027-01-20
5068	2	2026-09-01	2027-01-20
5069	1	2026-09-01	2027-01-20
5070	2	2026-09-01	2027-01-20
5071	1	2026-09-01	2027-01-20
5072	2	2026-09-01	2027-01-20
5073	1	2026-09-01	2027-01-20
5074	2	2026-09-01	2027-01-20
5075	1	2026-09-01	2027-01-20
5076	2	2026-09-01	2027-01-20
5077	1	2026-09-01	2027-01-20
5078	2	2026-09-01	2027-01-20
5079	1	2026-09-01	2027-01-20
5080	2	2026-09-01	2027-01-20
5081	1	2026-09-01	2027-01-20
5082	2	2026-09-01	2027-01-20
5083	1	2026-09-01	2027-01-20
5084	2	2026-09-01	2027-01-20
5085	1	2026-09-01	2027-01-20
5086	2	2026-09-01	2027-01-20
5087	1	2026-09-01	2027-01-20
5088	2	2026-09-01	2027-01-20
5089	1	2026-09-01	2027-01-20
5090	2	2026-09-01	2027-01-20
5091	1	2026-09-01	2027-01-20
5092	2	2026-09-01	2027-01-20
5093	1	2026-09-01	2027-01-20
5094	2	2026-09-01	2027-01-20
5095	1	2026-09-01	2027-01-20
5096	2	2026-09-01	2027-01-20
5097	1	2026-09-01	2027-01-20
5098	2	2026-09-01	2027-01-20
5099	1	2026-09-01	2027-01-20
5100	2	2026-09-01	2027-01-20
5101	1	2026-09-01	2027-01-20
5102	2	2026-09-01	2027-01-20
5103	1	2026-09-01	2027-01-20
5104	2	2026-09-01	2027-01-20
5105	1	2026-09-01	2027-01-20
5106	2	2026-09-01	2027-01-20
5107	1	2026-09-01	2027-01-20
5108	2	2026-09-01	2027-01-20
5109	1	2026-09-01	2027-01-20
5110	2	2026-09-01	2027-01-20
5111	1	2026-09-01	2027-01-20
5112	2	2026-09-01	2027-01-20
5113	1	2026-09-01	2027-01-20
5114	2	2026-09-01	2027-01-20
5115	1	2026-09-01	2027-01-20
5116	2	2026-09-01	2027-01-20
5117	1	2026-09-01	2027-01-20
5118	2	2026-09-01	2027-01-20
5119	1	2026-09-01	2027-01-20
5120	2	2026-09-01	2027-01-20
5121	1	2026-09-01	2027-01-20
5122	2	2026-09-01	2027-01-20
5123	1	2026-09-01	2027-01-20
5124	2	2026-09-01	2027-01-20
5125	1	2026-09-01	2027-01-20
5126	2	2026-09-01	2027-01-20
5127	1	2026-09-01	2027-01-20
5128	2	2026-09-01	2027-01-20
5129	1	2026-09-01	2027-01-20
5130	2	2026-09-01	2027-01-20
5131	1	2026-09-01	2027-01-20
5132	2	2026-09-01	2027-01-20
5133	1	2026-09-01	2027-01-20
5134	2	2026-09-01	2027-01-20
5135	1	2026-09-01	2027-01-20
5136	2	2026-09-01	2027-01-20
5137	1	2026-09-01	2027-01-20
5138	2	2026-09-01	2027-01-20
5139	1	2026-09-01	2027-01-20
5140	2	2026-09-01	2027-01-20
5141	1	2026-09-01	2027-01-20
5142	2	2026-09-01	2027-01-20
5143	1	2026-09-01	2027-01-20
5144	2	2026-09-01	2027-01-20
5145	1	2026-09-01	2027-01-20
5146	2	2026-09-01	2027-01-20
5147	1	2026-09-01	2027-01-20
5148	2	2026-09-01	2027-01-20
5149	1	2026-09-01	2027-01-20
5150	2	2026-09-01	2027-01-20
5151	1	2026-09-01	2027-01-20
5152	2	2026-09-01	2027-01-20
5153	1	2026-09-01	2027-01-20
5154	2	2026-09-01	2027-01-20
5155	1	2026-09-01	2027-01-20
5156	2	2026-09-01	2027-01-20
5157	1	2026-09-01	2027-01-20
5158	2	2026-09-01	2027-01-20
5159	1	2026-09-01	2027-01-20
5160	2	2026-09-01	2027-01-20
5161	1	2026-09-01	2027-01-20
5162	2	2026-09-01	2027-01-20
5163	1	2026-09-01	2027-01-20
5164	2	2026-09-01	2027-01-20
5165	1	2026-09-01	2027-01-20
5166	2	2026-09-01	2027-01-20
5167	1	2026-09-01	2027-01-20
5168	2	2026-09-01	2027-01-20
5169	1	2026-09-01	2027-01-20
5170	2	2026-09-01	2027-01-20
5171	1	2026-09-01	2027-01-20
5172	2	2026-09-01	2027-01-20
5173	1	2026-09-01	2027-01-20
5174	2	2026-09-01	2027-01-20
5175	1	2026-09-01	2027-01-20
5176	2	2026-09-01	2027-01-20
5177	1	2026-09-01	2027-01-20
5178	2	2026-09-01	2027-01-20
5179	1	2026-09-01	2027-01-20
5180	2	2026-09-01	2027-01-20
5181	1	2026-09-01	2027-01-20
5182	2	2026-09-01	2027-01-20
5183	1	2026-09-01	2027-01-20
5184	2	2026-09-01	2027-01-20
5185	1	2026-09-01	2027-01-20
5186	2	2026-09-01	2027-01-20
5187	1	2026-09-01	2027-01-20
5188	2	2026-09-01	2027-01-20
5189	1	2026-09-01	2027-01-20
5190	2	2026-09-01	2027-01-20
5191	1	2026-09-01	2027-01-20
5192	2	2026-09-01	2027-01-20
5193	1	2026-09-01	2027-01-20
5194	2	2026-09-01	2027-01-20
5195	1	2026-09-01	2027-01-20
5196	2	2026-09-01	2027-01-20
5197	1	2026-09-01	2027-01-20
5198	2	2026-09-01	2027-01-20
5199	1	2026-09-01	2027-01-20
5200	2	2026-09-01	2027-01-20
5201	1	2026-09-01	2027-01-20
5202	2	2026-09-01	2027-01-20
5203	1	2026-09-01	2027-01-20
5204	2	2026-09-01	2027-01-20
5205	1	2026-09-01	2027-01-20
5206	2	2026-09-01	2027-01-20
5207	1	2026-09-01	2027-01-20
5208	2	2026-09-01	2027-01-20
5209	1	2026-09-01	2027-01-20
5210	2	2026-09-01	2027-01-20
5211	1	2026-09-01	2027-01-20
5212	2	2026-09-01	2027-01-20
5213	1	2026-09-01	2027-01-20
5214	2	2026-09-01	2027-01-20
5215	1	2026-09-01	2027-01-20
5216	2	2026-09-01	2027-01-20
5217	1	2026-09-01	2027-01-20
5218	2	2026-09-01	2027-01-20
5219	1	2026-09-01	2027-01-20
5220	2	2026-09-01	2027-01-20
5221	1	2026-09-01	2027-01-20
5222	2	2026-09-01	2027-01-20
5223	1	2026-09-01	2027-01-20
5224	2	2026-09-01	2027-01-20
5225	1	2026-09-01	2027-01-20
5226	2	2026-09-01	2027-01-20
5227	1	2026-09-01	2027-01-20
5228	2	2026-09-01	2027-01-20
5229	1	2026-09-01	2027-01-20
5230	2	2026-09-01	2027-01-20
5231	1	2026-09-01	2027-01-20
5232	2	2026-09-01	2027-01-20
5233	1	2026-09-01	2027-01-20
5234	2	2026-09-01	2027-01-20
5235	1	2026-09-01	2027-01-20
5236	2	2026-09-01	2027-01-20
5237	1	2026-09-01	2027-01-20
5238	2	2026-09-01	2027-01-20
5239	1	2026-09-01	2027-01-20
5240	2	2026-09-01	2027-01-20
5241	1	2026-09-01	2027-01-20
5242	2	2026-09-01	2027-01-20
5243	1	2026-09-01	2027-01-20
5244	2	2026-09-01	2027-01-20
5245	1	2026-09-01	2027-01-20
5246	2	2026-09-01	2027-01-20
5247	1	2026-09-01	2027-01-20
5248	2	2026-09-01	2027-01-20
5249	1	2026-09-01	2027-01-20
5250	2	2026-09-01	2027-01-20
5251	1	2026-09-01	2027-01-20
5252	2	2026-09-01	2027-01-20
5253	1	2026-09-01	2027-01-20
5254	2	2026-09-01	2027-01-20
5255	1	2026-09-01	2027-01-20
5256	2	2026-09-01	2027-01-20
5257	1	2026-09-01	2027-01-20
5258	2	2026-09-01	2027-01-20
5259	1	2026-09-01	2027-01-20
5260	2	2026-09-01	2027-01-20
5261	1	2026-09-01	2027-01-20
5262	2	2026-09-01	2027-01-20
5263	1	2026-09-01	2027-01-20
5264	2	2026-09-01	2027-01-20
5265	1	2026-09-01	2027-01-20
5266	2	2026-09-01	2027-01-20
5267	1	2026-09-01	2027-01-20
5268	2	2026-09-01	2027-01-20
5269	1	2026-09-01	2027-01-20
5270	2	2026-09-01	2027-01-20
5271	1	2026-09-01	2027-01-20
5272	2	2026-09-01	2027-01-20
5273	1	2026-09-01	2027-01-20
5274	2	2026-09-01	2027-01-20
5275	1	2026-09-01	2027-01-20
5276	2	2026-09-01	2027-01-20
5277	1	2026-09-01	2027-01-20
5278	2	2026-09-01	2027-01-20
5279	1	2026-09-01	2027-01-20
5280	2	2026-09-01	2027-01-20
5281	1	2026-09-01	2027-01-20
5282	2	2026-09-01	2027-01-20
5283	1	2026-09-01	2027-01-20
5284	2	2026-09-01	2027-01-20
5285	1	2026-09-01	2027-01-20
5286	2	2026-09-01	2027-01-20
5287	1	2026-09-01	2027-01-20
5288	2	2026-09-01	2027-01-20
5289	1	2026-09-01	2027-01-20
5290	2	2026-09-01	2027-01-20
5291	1	2026-09-01	2027-01-20
5292	2	2026-09-01	2027-01-20
5293	1	2026-09-01	2027-01-20
5294	2	2026-09-01	2027-01-20
5295	1	2026-09-01	2027-01-20
5296	2	2026-09-01	2027-01-20
5297	1	2026-09-01	2027-01-20
5298	2	2026-09-01	2027-01-20
5299	1	2026-09-01	2027-01-20
5300	2	2026-09-01	2027-01-20
5301	1	2026-09-01	2027-01-20
5302	2	2026-09-01	2027-01-20
5303	1	2026-09-01	2027-01-20
5304	2	2026-09-01	2027-01-20
5305	1	2026-09-01	2027-01-20
5306	2	2026-09-01	2027-01-20
5307	1	2026-09-01	2027-01-20
5308	2	2026-09-01	2027-01-20
5309	1	2026-09-01	2027-01-20
5310	2	2026-09-01	2027-01-20
5311	1	2026-09-01	2027-01-20
5312	2	2026-09-01	2027-01-20
5313	1	2026-09-01	2027-01-20
5314	2	2026-09-01	2027-01-20
5315	1	2026-09-01	2027-01-20
5316	2	2026-09-01	2027-01-20
5317	1	2026-09-01	2027-01-20
5318	2	2026-09-01	2027-01-20
5319	1	2026-09-01	2027-01-20
5320	2	2026-09-01	2027-01-20
5321	1	2026-09-01	2027-01-20
5322	2	2026-09-01	2027-01-20
5323	1	2026-09-01	2027-01-20
5324	2	2026-09-01	2027-01-20
5325	1	2026-09-01	2027-01-20
5326	2	2026-09-01	2027-01-20
5327	1	2026-09-01	2027-01-20
5328	2	2026-09-01	2027-01-20
5329	1	2026-09-01	2027-01-20
5330	2	2026-09-01	2027-01-20
5331	1	2026-09-01	2027-01-20
5332	2	2026-09-01	2027-01-20
5333	1	2026-09-01	2027-01-20
5334	2	2026-09-01	2027-01-20
5335	1	2026-09-01	2027-01-20
5336	2	2026-09-01	2027-01-20
5337	1	2026-09-01	2027-01-20
5338	2	2026-09-01	2027-01-20
5339	1	2026-09-01	2027-01-20
5340	2	2026-09-01	2027-01-20
5341	1	2026-09-01	2027-01-20
5342	2	2026-09-01	2027-01-20
5343	1	2026-09-01	2027-01-20
5344	2	2026-09-01	2027-01-20
5345	1	2026-09-01	2027-01-20
5346	2	2026-09-01	2027-01-20
5347	1	2026-09-01	2027-01-20
5348	2	2026-09-01	2027-01-20
5349	1	2026-09-01	2027-01-20
5350	2	2026-09-01	2027-01-20
5351	1	2026-09-01	2027-01-20
5352	2	2026-09-01	2027-01-20
5353	1	2026-09-01	2027-01-20
5354	2	2026-09-01	2027-01-20
5355	1	2026-09-01	2027-01-20
5356	2	2026-09-01	2027-01-20
5357	1	2026-09-01	2027-01-20
5358	2	2026-09-01	2027-01-20
5359	1	2026-09-01	2027-01-20
5360	2	2026-09-01	2027-01-20
5361	1	2026-09-01	2027-01-20
5362	2	2026-09-01	2027-01-20
5363	1	2026-09-01	2027-01-20
5364	2	2026-09-01	2027-01-20
5365	1	2026-09-01	2027-01-20
5366	2	2026-09-01	2027-01-20
5367	1	2026-09-01	2027-01-20
5368	2	2026-09-01	2027-01-20
5369	1	2026-09-01	2027-01-20
5370	2	2026-09-01	2027-01-20
5371	1	2026-09-01	2027-01-20
5372	2	2026-09-01	2027-01-20
5373	1	2026-09-01	2027-01-20
5374	2	2026-09-01	2027-01-20
5375	1	2026-09-01	2027-01-20
5376	2	2026-09-01	2027-01-20
5377	1	2026-09-01	2027-01-20
5378	2	2026-09-01	2027-01-20
5379	1	2026-09-01	2027-01-20
5380	2	2026-09-01	2027-01-20
5381	1	2026-09-01	2027-01-20
5382	2	2026-09-01	2027-01-20
5383	1	2026-09-01	2027-01-20
5384	2	2026-09-01	2027-01-20
5385	1	2026-09-01	2027-01-20
5386	2	2026-09-01	2027-01-20
5387	1	2026-09-01	2027-01-20
5388	2	2026-09-01	2027-01-20
5389	1	2026-09-01	2027-01-20
5390	2	2026-09-01	2027-01-20
5391	1	2026-09-01	2027-01-20
5392	2	2026-09-01	2027-01-20
5393	1	2026-09-01	2027-01-20
5394	2	2026-09-01	2027-01-20
5395	1	2026-09-01	2027-01-20
5396	2	2026-09-01	2027-01-20
5397	1	2026-09-01	2027-01-20
5398	2	2026-09-01	2027-01-20
5399	1	2026-09-01	2027-01-20
5400	2	2026-09-01	2027-01-20
5401	1	2026-09-01	2027-01-20
5402	2	2026-09-01	2027-01-20
5403	1	2026-09-01	2027-01-20
5404	2	2026-09-01	2027-01-20
5405	1	2026-09-01	2027-01-20
5406	2	2026-09-01	2027-01-20
5407	1	2026-09-01	2027-01-20
5408	2	2026-09-01	2027-01-20
5409	1	2026-09-01	2027-01-20
5410	2	2026-09-01	2027-01-20
5411	1	2026-09-01	2027-01-20
5412	2	2026-09-01	2027-01-20
5413	1	2026-09-01	2027-01-20
5414	2	2026-09-01	2027-01-20
5415	1	2026-09-01	2027-01-20
5416	2	2026-09-01	2027-01-20
5417	1	2026-09-01	2027-01-20
5418	2	2026-09-01	2027-01-20
5419	1	2026-09-01	2027-01-20
5420	2	2026-09-01	2027-01-20
5421	1	2026-09-01	2027-01-20
5422	2	2026-09-01	2027-01-20
5423	1	2026-09-01	2027-01-20
5424	2	2026-09-01	2027-01-20
5425	1	2026-09-01	2027-01-20
5426	2	2026-09-01	2027-01-20
5427	1	2026-09-01	2027-01-20
5428	2	2026-09-01	2027-01-20
5429	1	2026-09-01	2027-01-20
5430	2	2026-09-01	2027-01-20
5431	1	2026-09-01	2027-01-20
5432	2	2026-09-01	2027-01-20
5433	1	2026-09-01	2027-01-20
5434	2	2026-09-01	2027-01-20
5435	1	2026-09-01	2027-01-20
5436	2	2026-09-01	2027-01-20
5437	1	2026-09-01	2027-01-20
5438	2	2026-09-01	2027-01-20
5439	1	2026-09-01	2027-01-20
5440	2	2026-09-01	2027-01-20
5441	1	2026-09-01	2027-01-20
5442	2	2026-09-01	2027-01-20
5443	1	2026-09-01	2027-01-20
5444	2	2026-09-01	2027-01-20
5445	1	2026-09-01	2027-01-20
5446	2	2026-09-01	2027-01-20
5447	1	2026-09-01	2027-01-20
5448	2	2026-09-01	2027-01-20
5449	1	2026-09-01	2027-01-20
5450	2	2026-09-01	2027-01-20
5451	1	2026-09-01	2027-01-20
5452	2	2026-09-01	2027-01-20
5453	1	2026-09-01	2027-01-20
5454	2	2026-09-01	2027-01-20
5455	1	2026-09-01	2027-01-20
5456	2	2026-09-01	2027-01-20
5457	1	2026-09-01	2027-01-20
5458	2	2026-09-01	2027-01-20
5459	1	2026-09-01	2027-01-20
5460	2	2026-09-01	2027-01-20
5461	1	2026-09-01	2027-01-20
5462	2	2026-09-01	2027-01-20
5463	1	2026-09-01	2027-01-20
5464	2	2026-09-01	2027-01-20
5465	1	2026-09-01	2027-01-20
5466	2	2026-09-01	2027-01-20
5467	1	2026-09-01	2027-01-20
5468	2	2026-09-01	2027-01-20
5469	1	2026-09-01	2027-01-20
5470	2	2026-09-01	2027-01-20
5471	1	2026-09-01	2027-01-20
5472	2	2026-09-01	2027-01-20
5473	1	2026-09-01	2027-01-20
5474	2	2026-09-01	2027-01-20
5475	1	2026-09-01	2027-01-20
5476	2	2026-09-01	2027-01-20
5477	1	2026-09-01	2027-01-20
5478	2	2026-09-01	2027-01-20
5479	1	2026-09-01	2027-01-20
5480	2	2026-09-01	2027-01-20
5481	1	2026-09-01	2027-01-20
5482	2	2026-09-01	2027-01-20
5483	1	2026-09-01	2027-01-20
5484	2	2026-09-01	2027-01-20
5485	1	2026-09-01	2027-01-20
5486	2	2026-09-01	2027-01-20
5487	1	2026-09-01	2027-01-20
5488	2	2026-09-01	2027-01-20
5489	1	2026-09-01	2027-01-20
5490	2	2026-09-01	2027-01-20
5491	1	2026-09-01	2027-01-20
5492	2	2026-09-01	2027-01-20
5493	1	2026-09-01	2027-01-20
5494	2	2026-09-01	2027-01-20
5495	1	2026-09-01	2027-01-20
5496	2	2026-09-01	2027-01-20
5497	1	2026-09-01	2027-01-20
5498	2	2026-09-01	2027-01-20
5499	1	2026-09-01	2027-01-20
5500	2	2026-09-01	2027-01-20
5501	1	2026-09-01	2027-01-20
5502	2	2026-09-01	2027-01-20
5503	1	2026-09-01	2027-01-20
5504	2	2026-09-01	2027-01-20
5505	1	2026-09-01	2027-01-20
5506	2	2026-09-01	2027-01-20
5507	1	2026-09-01	2027-01-20
5508	2	2026-09-01	2027-01-20
5509	1	2026-09-01	2027-01-20
5510	2	2026-09-01	2027-01-20
5511	1	2026-09-01	2027-01-20
5512	2	2026-09-01	2027-01-20
5513	1	2026-09-01	2027-01-20
5514	2	2026-09-01	2027-01-20
5515	1	2026-09-01	2027-01-20
5516	2	2026-09-01	2027-01-20
5517	1	2026-09-01	2027-01-20
5518	2	2026-09-01	2027-01-20
5519	1	2026-09-01	2027-01-20
5520	2	2026-09-01	2027-01-20
5521	1	2026-09-01	2027-01-20
5522	2	2026-09-01	2027-01-20
5523	1	2026-09-01	2027-01-20
5524	2	2026-09-01	2027-01-20
5525	1	2026-09-01	2027-01-20
5526	2	2026-09-01	2027-01-20
5527	1	2026-09-01	2027-01-20
5528	2	2026-09-01	2027-01-20
5529	1	2026-09-01	2027-01-20
5530	2	2026-09-01	2027-01-20
5531	1	2026-09-01	2027-01-20
5532	2	2026-09-01	2027-01-20
5533	1	2026-09-01	2027-01-20
5534	2	2026-09-01	2027-01-20
5535	1	2026-09-01	2027-01-20
5536	2	2026-09-01	2027-01-20
5537	1	2026-09-01	2027-01-20
5538	2	2026-09-01	2027-01-20
5539	1	2026-09-01	2027-01-20
5540	2	2026-09-01	2027-01-20
5541	1	2026-09-01	2027-01-20
5542	2	2026-09-01	2027-01-20
5543	1	2026-09-01	2027-01-20
5544	2	2026-09-01	2027-01-20
5545	1	2026-09-01	2027-01-20
5546	2	2026-09-01	2027-01-20
5547	1	2026-09-01	2027-01-20
5548	2	2026-09-01	2027-01-20
5549	1	2026-09-01	2027-01-20
5550	2	2026-09-01	2027-01-20
5551	1	2026-09-01	2027-01-20
5552	2	2026-09-01	2027-01-20
5553	1	2026-09-01	2027-01-20
5554	2	2026-09-01	2027-01-20
5555	1	2026-09-01	2027-01-20
5556	2	2026-09-01	2027-01-20
5557	1	2026-09-01	2027-01-20
5558	2	2026-09-01	2027-01-20
5559	1	2026-09-01	2027-01-20
5560	2	2026-09-01	2027-01-20
5561	1	2026-09-01	2027-01-20
5562	2	2026-09-01	2027-01-20
5563	1	2026-09-01	2027-01-20
5564	2	2026-09-01	2027-01-20
5565	1	2026-09-01	2027-01-20
5566	2	2026-09-01	2027-01-20
5567	1	2026-09-01	2027-01-20
5568	2	2026-09-01	2027-01-20
5569	1	2026-09-01	2027-01-20
5570	2	2026-09-01	2027-01-20
5571	1	2026-09-01	2027-01-20
5572	2	2026-09-01	2027-01-20
5573	1	2026-09-01	2027-01-20
5574	2	2026-09-01	2027-01-20
5575	1	2026-09-01	2027-01-20
5576	2	2026-09-01	2027-01-20
5577	1	2026-09-01	2027-01-20
5578	2	2026-09-01	2027-01-20
5579	1	2026-09-01	2027-01-20
5580	2	2026-09-01	2027-01-20
5581	1	2026-09-01	2027-01-20
5582	2	2026-09-01	2027-01-20
5583	1	2026-09-01	2027-01-20
5584	2	2026-09-01	2027-01-20
5585	1	2026-09-01	2027-01-20
5586	2	2026-09-01	2027-01-20
5587	1	2026-09-01	2027-01-20
5588	2	2026-09-01	2027-01-20
5589	1	2026-09-01	2027-01-20
5590	2	2026-09-01	2027-01-20
5591	1	2026-09-01	2027-01-20
5592	2	2026-09-01	2027-01-20
5593	1	2026-09-01	2027-01-20
5594	2	2026-09-01	2027-01-20
5595	1	2026-09-01	2027-01-20
5596	2	2026-09-01	2027-01-20
5597	1	2026-09-01	2027-01-20
5598	2	2026-09-01	2027-01-20
5599	1	2026-09-01	2027-01-20
5600	2	2026-09-01	2027-01-20
5601	1	2026-09-01	2027-01-20
5602	2	2026-09-01	2027-01-20
5603	1	2026-09-01	2027-01-20
5604	2	2026-09-01	2027-01-20
5605	1	2026-09-01	2027-01-20
5606	2	2026-09-01	2027-01-20
5607	1	2026-09-01	2027-01-20
5608	2	2026-09-01	2027-01-20
5609	1	2026-09-01	2027-01-20
5610	2	2026-09-01	2027-01-20
5611	1	2026-09-01	2027-01-20
5612	2	2026-09-01	2027-01-20
5613	1	2026-09-01	2027-01-20
5614	2	2026-09-01	2027-01-20
5615	1	2026-09-01	2027-01-20
5616	2	2026-09-01	2027-01-20
5617	1	2026-09-01	2027-01-20
5618	2	2026-09-01	2027-01-20
5619	1	2026-09-01	2027-01-20
5620	2	2026-09-01	2027-01-20
5621	1	2026-09-01	2027-01-20
5622	2	2026-09-01	2027-01-20
5623	1	2026-09-01	2027-01-20
5624	2	2026-09-01	2027-01-20
5625	1	2026-09-01	2027-01-20
5626	2	2026-09-01	2027-01-20
5627	1	2026-09-01	2027-01-20
5628	2	2026-09-01	2027-01-20
5629	1	2026-09-01	2027-01-20
5630	2	2026-09-01	2027-01-20
5631	1	2026-09-01	2027-01-20
5632	2	2026-09-01	2027-01-20
5633	1	2026-09-01	2027-01-20
5634	2	2026-09-01	2027-01-20
5635	1	2026-09-01	2027-01-20
5636	2	2026-09-01	2027-01-20
5637	1	2026-09-01	2027-01-20
5638	2	2026-09-01	2027-01-20
5639	1	2026-09-01	2027-01-20
5640	2	2026-09-01	2027-01-20
5641	1	2026-09-01	2027-01-20
5642	2	2026-09-01	2027-01-20
5643	1	2026-09-01	2027-01-20
5644	2	2026-09-01	2027-01-20
5645	1	2026-09-01	2027-01-20
5646	2	2026-09-01	2027-01-20
5647	1	2026-09-01	2027-01-20
5648	2	2026-09-01	2027-01-20
5649	1	2026-09-01	2027-01-20
5650	2	2026-09-01	2027-01-20
5651	1	2026-09-01	2027-01-20
5652	2	2026-09-01	2027-01-20
5653	1	2026-09-01	2027-01-20
5654	2	2026-09-01	2027-01-20
5655	1	2026-09-01	2027-01-20
5656	2	2026-09-01	2027-01-20
5657	1	2026-09-01	2027-01-20
5658	2	2026-09-01	2027-01-20
5659	1	2026-09-01	2027-01-20
5660	2	2026-09-01	2027-01-20
5661	1	2026-09-01	2027-01-20
5662	2	2026-09-01	2027-01-20
5663	1	2026-09-01	2027-01-20
5664	2	2026-09-01	2027-01-20
5665	1	2026-09-01	2027-01-20
5666	2	2026-09-01	2027-01-20
5667	1	2026-09-01	2027-01-20
5668	2	2026-09-01	2027-01-20
5669	1	2026-09-01	2027-01-20
5670	2	2026-09-01	2027-01-20
5671	1	2026-09-01	2027-01-20
5672	2	2026-09-01	2027-01-20
5673	1	2026-09-01	2027-01-20
5674	2	2026-09-01	2027-01-20
5675	1	2026-09-01	2027-01-20
5676	2	2026-09-01	2027-01-20
5677	1	2026-09-01	2027-01-20
5678	2	2026-09-01	2027-01-20
5679	1	2026-09-01	2027-01-20
5680	2	2026-09-01	2027-01-20
5681	1	2026-09-01	2027-01-20
5682	2	2026-09-01	2027-01-20
5683	1	2026-09-01	2027-01-20
5684	2	2026-09-01	2027-01-20
5685	1	2026-09-01	2027-01-20
5686	2	2026-09-01	2027-01-20
5687	1	2026-09-01	2027-01-20
5688	2	2026-09-01	2027-01-20
5689	1	2026-09-01	2027-01-20
5690	2	2026-09-01	2027-01-20
5691	1	2026-09-01	2027-01-20
5692	2	2026-09-01	2027-01-20
5693	1	2026-09-01	2027-01-20
5694	2	2026-09-01	2027-01-20
5695	1	2026-09-01	2027-01-20
5696	2	2026-09-01	2027-01-20
5697	1	2026-09-01	2027-01-20
5698	2	2026-09-01	2027-01-20
5699	1	2026-09-01	2027-01-20
5700	2	2026-09-01	2027-01-20
5701	1	2026-09-01	2027-01-20
5702	2	2026-09-01	2027-01-20
5703	1	2026-09-01	2027-01-20
5704	2	2026-09-01	2027-01-20
5705	1	2026-09-01	2027-01-20
5706	2	2026-09-01	2027-01-20
5707	1	2026-09-01	2027-01-20
5708	2	2026-09-01	2027-01-20
5709	1	2026-09-01	2027-01-20
5710	2	2026-09-01	2027-01-20
5711	1	2026-09-01	2027-01-20
5712	2	2026-09-01	2027-01-20
5713	1	2026-09-01	2027-01-20
5714	2	2026-09-01	2027-01-20
5715	1	2026-09-01	2027-01-20
5716	2	2026-09-01	2027-01-20
5717	1	2026-09-01	2027-01-20
5718	2	2026-09-01	2027-01-20
5719	1	2026-09-01	2027-01-20
5720	2	2026-09-01	2027-01-20
5721	1	2026-09-01	2027-01-20
5722	2	2026-09-01	2027-01-20
5723	1	2026-09-01	2027-01-20
5724	2	2026-09-01	2027-01-20
5725	1	2026-09-01	2027-01-20
5726	2	2026-09-01	2027-01-20
5727	1	2026-09-01	2027-01-20
5728	2	2026-09-01	2027-01-20
5729	1	2026-09-01	2027-01-20
5730	2	2026-09-01	2027-01-20
5731	1	2026-09-01	2027-01-20
5732	2	2026-09-01	2027-01-20
5733	1	2026-09-01	2027-01-20
5734	2	2026-09-01	2027-01-20
5735	1	2026-09-01	2027-01-20
5736	2	2026-09-01	2027-01-20
5737	1	2026-09-01	2027-01-20
5738	2	2026-09-01	2027-01-20
5739	1	2026-09-01	2027-01-20
5740	2	2026-09-01	2027-01-20
5741	1	2026-09-01	2027-01-20
5742	2	2026-09-01	2027-01-20
5743	1	2026-09-01	2027-01-20
5744	2	2026-09-01	2027-01-20
5745	1	2026-09-01	2027-01-20
5746	2	2026-09-01	2027-01-20
5747	1	2026-09-01	2027-01-20
5748	2	2026-09-01	2027-01-20
5749	1	2026-09-01	2027-01-20
5750	2	2026-09-01	2027-01-20
5751	1	2026-09-01	2027-01-20
5752	2	2026-09-01	2027-01-20
5753	1	2026-09-01	2027-01-20
5754	2	2026-09-01	2027-01-20
5755	1	2026-09-01	2027-01-20
5756	2	2026-09-01	2027-01-20
5757	1	2026-09-01	2027-01-20
5758	2	2026-09-01	2027-01-20
5759	1	2026-09-01	2027-01-20
5760	2	2026-09-01	2027-01-20
5761	1	2026-09-01	2027-01-20
5762	2	2026-09-01	2027-01-20
5763	1	2026-09-01	2027-01-20
5764	2	2026-09-01	2027-01-20
5765	1	2026-09-01	2027-01-20
5766	2	2026-09-01	2027-01-20
5767	1	2026-09-01	2027-01-20
5768	2	2026-09-01	2027-01-20
5769	1	2026-09-01	2027-01-20
5770	2	2026-09-01	2027-01-20
5771	1	2026-09-01	2027-01-20
5772	2	2026-09-01	2027-01-20
5773	1	2026-09-01	2027-01-20
5774	2	2026-09-01	2027-01-20
5775	1	2026-09-01	2027-01-20
5776	2	2026-09-01	2027-01-20
5777	1	2026-09-01	2027-01-20
5778	2	2026-09-01	2027-01-20
5779	1	2026-09-01	2027-01-20
5780	2	2026-09-01	2027-01-20
5781	1	2026-09-01	2027-01-20
5782	2	2026-09-01	2027-01-20
5783	1	2026-09-01	2027-01-20
5784	2	2026-09-01	2027-01-20
5785	1	2026-09-01	2027-01-20
5786	2	2026-09-01	2027-01-20
5787	1	2026-09-01	2027-01-20
5788	2	2026-09-01	2027-01-20
5789	1	2026-09-01	2027-01-20
5790	2	2026-09-01	2027-01-20
5791	1	2026-09-01	2027-01-20
5792	2	2026-09-01	2027-01-20
5793	1	2026-09-01	2027-01-20
5794	2	2026-09-01	2027-01-20
5795	1	2026-09-01	2027-01-20
5796	2	2026-09-01	2027-01-20
5797	1	2026-09-01	2027-01-20
5798	2	2026-09-01	2027-01-20
5799	1	2026-09-01	2027-01-20
5800	2	2026-09-01	2027-01-20
5801	1	2026-09-01	2027-01-20
5802	2	2026-09-01	2027-01-20
5803	1	2026-09-01	2027-01-20
5804	2	2026-09-01	2027-01-20
5805	1	2026-09-01	2027-01-20
5806	2	2026-09-01	2027-01-20
5807	1	2026-09-01	2027-01-20
5808	2	2026-09-01	2027-01-20
5809	1	2026-09-01	2027-01-20
5810	2	2026-09-01	2027-01-20
5811	1	2026-09-01	2027-01-20
5812	2	2026-09-01	2027-01-20
5813	1	2026-09-01	2027-01-20
5814	2	2026-09-01	2027-01-20
5815	1	2026-09-01	2027-01-20
5816	2	2026-09-01	2027-01-20
5817	1	2026-09-01	2027-01-20
5818	2	2026-09-01	2027-01-20
5819	1	2026-09-01	2027-01-20
5820	2	2026-09-01	2027-01-20
5821	1	2026-09-01	2027-01-20
5822	2	2026-09-01	2027-01-20
5823	1	2026-09-01	2027-01-20
5824	2	2026-09-01	2027-01-20
5825	1	2026-09-01	2027-01-20
5826	2	2026-09-01	2027-01-20
5827	1	2026-09-01	2027-01-20
5828	2	2026-09-01	2027-01-20
5829	1	2026-09-01	2027-01-20
5830	2	2026-09-01	2027-01-20
5831	1	2026-09-01	2027-01-20
5832	2	2026-09-01	2027-01-20
5833	1	2026-09-01	2027-01-20
5834	2	2026-09-01	2027-01-20
5835	1	2026-09-01	2027-01-20
5836	2	2026-09-01	2027-01-20
5837	1	2026-09-01	2027-01-20
5838	2	2026-09-01	2027-01-20
5839	1	2026-09-01	2027-01-20
5840	2	2026-09-01	2027-01-20
5841	1	2026-09-01	2027-01-20
5842	2	2026-09-01	2027-01-20
5843	1	2026-09-01	2027-01-20
5844	2	2026-09-01	2027-01-20
5845	1	2026-09-01	2027-01-20
5846	2	2026-09-01	2027-01-20
5847	1	2026-09-01	2027-01-20
5848	2	2026-09-01	2027-01-20
5849	1	2026-09-01	2027-01-20
5850	2	2026-09-01	2027-01-20
5851	1	2026-09-01	2027-01-20
5852	2	2026-09-01	2027-01-20
5853	1	2026-09-01	2027-01-20
5854	2	2026-09-01	2027-01-20
5855	1	2026-09-01	2027-01-20
5856	2	2026-09-01	2027-01-20
5857	1	2026-09-01	2027-01-20
5858	2	2026-09-01	2027-01-20
5859	1	2026-09-01	2027-01-20
5860	2	2026-09-01	2027-01-20
5861	1	2026-09-01	2027-01-20
5862	2	2026-09-01	2027-01-20
5863	1	2026-09-01	2027-01-20
5864	2	2026-09-01	2027-01-20
5865	1	2026-09-01	2027-01-20
5866	2	2026-09-01	2027-01-20
5867	1	2026-09-01	2027-01-20
5868	2	2026-09-01	2027-01-20
5869	1	2026-09-01	2027-01-20
5870	2	2026-09-01	2027-01-20
5871	1	2026-09-01	2027-01-20
5872	2	2026-09-01	2027-01-20
5873	1	2026-09-01	2027-01-20
5874	2	2026-09-01	2027-01-20
5875	1	2026-09-01	2027-01-20
5876	2	2026-09-01	2027-01-20
5877	1	2026-09-01	2027-01-20
5878	2	2026-09-01	2027-01-20
5879	1	2026-09-01	2027-01-20
5880	2	2026-09-01	2027-01-20
5881	1	2026-09-01	2027-01-20
5882	2	2026-09-01	2027-01-20
5883	1	2026-09-01	2027-01-20
5884	2	2026-09-01	2027-01-20
5885	1	2026-09-01	2027-01-20
5886	2	2026-09-01	2027-01-20
5887	1	2026-09-01	2027-01-20
5888	2	2026-09-01	2027-01-20
5889	1	2026-09-01	2027-01-20
5890	2	2026-09-01	2027-01-20
5891	1	2026-09-01	2027-01-20
5892	2	2026-09-01	2027-01-20
5893	1	2026-09-01	2027-01-20
5894	2	2026-09-01	2027-01-20
5895	1	2026-09-01	2027-01-20
5896	2	2026-09-01	2027-01-20
5897	1	2026-09-01	2027-01-20
5898	2	2026-09-01	2027-01-20
5899	1	2026-09-01	2027-01-20
5900	2	2026-09-01	2027-01-20
5901	1	2026-09-01	2027-01-20
5902	2	2026-09-01	2027-01-20
5903	1	2026-09-01	2027-01-20
5904	2	2026-09-01	2027-01-20
5905	1	2026-09-01	2027-01-20
5906	2	2026-09-01	2027-01-20
5907	1	2026-09-01	2027-01-20
5908	2	2026-09-01	2027-01-20
5909	1	2026-09-01	2027-01-20
5910	2	2026-09-01	2027-01-20
5911	1	2026-09-01	2027-01-20
5912	2	2026-09-01	2027-01-20
5913	1	2026-09-01	2027-01-20
5914	2	2026-09-01	2027-01-20
5915	1	2026-09-01	2027-01-20
5916	2	2026-09-01	2027-01-20
5917	1	2026-09-01	2027-01-20
5918	2	2026-09-01	2027-01-20
5919	1	2026-09-01	2027-01-20
5920	2	2026-09-01	2027-01-20
5921	1	2026-09-01	2027-01-20
5922	2	2026-09-01	2027-01-20
5923	1	2026-09-01	2027-01-20
5924	2	2026-09-01	2027-01-20
5925	1	2026-09-01	2027-01-20
5926	2	2026-09-01	2027-01-20
5927	1	2026-09-01	2027-01-20
5928	2	2026-09-01	2027-01-20
5929	1	2026-09-01	2027-01-20
5930	2	2026-09-01	2027-01-20
5931	1	2026-09-01	2027-01-20
5932	2	2026-09-01	2027-01-20
5933	1	2026-09-01	2027-01-20
5934	2	2026-09-01	2027-01-20
5935	1	2026-09-01	2027-01-20
5936	2	2026-09-01	2027-01-20
5937	1	2026-09-01	2027-01-20
5938	2	2026-09-01	2027-01-20
5939	1	2026-09-01	2027-01-20
5940	2	2026-09-01	2027-01-20
5941	1	2026-09-01	2027-01-20
5942	2	2026-09-01	2027-01-20
5943	1	2026-09-01	2027-01-20
5944	2	2026-09-01	2027-01-20
5945	1	2026-09-01	2027-01-20
5946	2	2026-09-01	2027-01-20
5947	1	2026-09-01	2027-01-20
5948	2	2026-09-01	2027-01-20
5949	1	2026-09-01	2027-01-20
5950	2	2026-09-01	2027-01-20
5951	1	2026-09-01	2027-01-20
5952	2	2026-09-01	2027-01-20
5953	1	2026-09-01	2027-01-20
5954	2	2026-09-01	2027-01-20
5955	1	2026-09-01	2027-01-20
5956	2	2026-09-01	2027-01-20
5957	1	2026-09-01	2027-01-20
5958	2	2026-09-01	2027-01-20
5959	1	2026-09-01	2027-01-20
5960	2	2026-09-01	2027-01-20
5961	1	2026-09-01	2027-01-20
5962	2	2026-09-01	2027-01-20
5963	1	2026-09-01	2027-01-20
5964	2	2026-09-01	2027-01-20
5965	1	2026-09-01	2027-01-20
5966	2	2026-09-01	2027-01-20
5967	1	2026-09-01	2027-01-20
5968	2	2026-09-01	2027-01-20
5969	1	2026-09-01	2027-01-20
5970	2	2026-09-01	2027-01-20
5971	1	2026-09-01	2027-01-20
5972	2	2026-09-01	2027-01-20
5973	1	2026-09-01	2027-01-20
5974	2	2026-09-01	2027-01-20
5975	1	2026-09-01	2027-01-20
5976	2	2026-09-01	2027-01-20
5977	1	2026-09-01	2027-01-20
5978	2	2026-09-01	2027-01-20
5979	1	2026-09-01	2027-01-20
5980	2	2026-09-01	2027-01-20
5981	1	2026-09-01	2027-01-20
5982	2	2026-09-01	2027-01-20
5983	1	2026-09-01	2027-01-20
5984	2	2026-09-01	2027-01-20
5985	1	2026-09-01	2027-01-20
5986	2	2026-09-01	2027-01-20
5987	1	2026-09-01	2027-01-20
5988	2	2026-09-01	2027-01-20
5989	1	2026-09-01	2027-01-20
5990	2	2026-09-01	2027-01-20
5991	1	2026-09-01	2027-01-20
5992	2	2026-09-01	2027-01-20
5993	1	2026-09-01	2027-01-20
5994	2	2026-09-01	2027-01-20
5995	1	2026-09-01	2027-01-20
5996	2	2026-09-01	2027-01-20
5997	1	2026-09-01	2027-01-20
5998	2	2026-09-01	2027-01-20
5999	1	2026-09-01	2027-01-20
6000	2	2026-09-01	2027-01-20
6001	1	2026-09-01	2027-01-20
6002	2	2026-09-01	2027-01-20
6003	1	2026-09-01	2027-01-20
6004	2	2026-09-01	2027-01-20
6005	1	2026-09-01	2027-01-20
6006	2	2026-09-01	2027-01-20
6007	1	2026-09-01	2027-01-20
6008	2	2026-09-01	2027-01-20
6009	1	2026-09-01	2027-01-20
6010	2	2026-09-01	2027-01-20
6011	1	2026-09-01	2027-01-20
6012	2	2026-09-01	2027-01-20
6013	1	2026-09-01	2027-01-20
6014	2	2026-09-01	2027-01-20
6015	1	2026-09-01	2027-01-20
6016	2	2026-09-01	2027-01-20
6017	1	2026-09-01	2027-01-20
6018	2	2026-09-01	2027-01-20
6019	1	2026-09-01	2027-01-20
6020	2	2026-09-01	2027-01-20
6021	1	2026-09-01	2027-01-20
6022	2	2026-09-01	2027-01-20
6023	1	2026-09-01	2027-01-20
6024	2	2026-09-01	2027-01-20
6025	1	2026-09-01	2027-01-20
6026	2	2026-09-01	2027-01-20
6027	1	2026-09-01	2027-01-20
6028	2	2026-09-01	2027-01-20
6029	1	2026-09-01	2027-01-20
6030	2	2026-09-01	2027-01-20
6031	1	2026-09-01	2027-01-20
6032	2	2026-09-01	2027-01-20
6033	1	2026-09-01	2027-01-20
6034	2	2026-09-01	2027-01-20
6035	1	2026-09-01	2027-01-20
6036	2	2026-09-01	2027-01-20
6037	1	2026-09-01	2027-01-20
6038	2	2026-09-01	2027-01-20
6039	1	2026-09-01	2027-01-20
6040	2	2026-09-01	2027-01-20
6041	1	2026-09-01	2027-01-20
6042	2	2026-09-01	2027-01-20
6043	1	2026-09-01	2027-01-20
6044	2	2026-09-01	2027-01-20
6045	1	2026-09-01	2027-01-20
6046	2	2026-09-01	2027-01-20
6047	1	2026-09-01	2027-01-20
6048	2	2026-09-01	2027-01-20
6049	1	2026-09-01	2027-01-20
6050	2	2026-09-01	2027-01-20
6051	1	2026-09-01	2027-01-20
6052	2	2026-09-01	2027-01-20
6053	1	2026-09-01	2027-01-20
6054	2	2026-09-01	2027-01-20
6055	1	2026-09-01	2027-01-20
6056	2	2026-09-01	2027-01-20
6057	1	2026-09-01	2027-01-20
6058	2	2026-09-01	2027-01-20
6059	1	2026-09-01	2027-01-20
6060	2	2026-09-01	2027-01-20
6061	1	2026-09-01	2027-01-20
6062	2	2026-09-01	2027-01-20
6063	1	2026-09-01	2027-01-20
6064	2	2026-09-01	2027-01-20
6065	1	2026-09-01	2027-01-20
6066	2	2026-09-01	2027-01-20
6067	1	2026-09-01	2027-01-20
6068	2	2026-09-01	2027-01-20
6069	1	2026-09-01	2027-01-20
6070	2	2026-09-01	2027-01-20
6071	1	2026-09-01	2027-01-20
6072	2	2026-09-01	2027-01-20
6073	1	2026-09-01	2027-01-20
6074	2	2026-09-01	2027-01-20
6075	1	2026-09-01	2027-01-20
6076	2	2026-09-01	2027-01-20
6077	1	2026-09-01	2027-01-20
6078	2	2026-09-01	2027-01-20
6079	1	2026-09-01	2027-01-20
6080	2	2026-09-01	2027-01-20
6081	1	2026-09-01	2027-01-20
6082	2	2026-09-01	2027-01-20
6083	1	2026-09-01	2027-01-20
6084	2	2026-09-01	2027-01-20
6085	1	2026-09-01	2027-01-20
6086	2	2026-09-01	2027-01-20
6087	1	2026-09-01	2027-01-20
6088	2	2026-09-01	2027-01-20
6089	1	2026-09-01	2027-01-20
6090	2	2026-09-01	2027-01-20
6091	1	2026-09-01	2027-01-20
6092	2	2026-09-01	2027-01-20
6093	1	2026-09-01	2027-01-20
6094	2	2026-09-01	2027-01-20
6095	1	2026-09-01	2027-01-20
6096	2	2026-09-01	2027-01-20
6097	1	2026-09-01	2027-01-20
6098	2	2026-09-01	2027-01-20
6099	1	2026-09-01	2027-01-20
6100	2	2026-09-01	2027-01-20
6101	1	2026-09-01	2027-01-20
6102	2	2026-09-01	2027-01-20
6103	1	2026-09-01	2027-01-20
6104	2	2026-09-01	2027-01-20
6105	1	2026-09-01	2027-01-20
6106	2	2026-09-01	2027-01-20
6107	1	2026-09-01	2027-01-20
6108	2	2026-09-01	2027-01-20
6109	1	2026-09-01	2027-01-20
6110	2	2026-09-01	2027-01-20
6111	1	2026-09-01	2027-01-20
6112	2	2026-09-01	2027-01-20
6113	1	2026-09-01	2027-01-20
6114	2	2026-09-01	2027-01-20
6115	1	2026-09-01	2027-01-20
6116	2	2026-09-01	2027-01-20
6117	1	2026-09-01	2027-01-20
6118	2	2026-09-01	2027-01-20
6119	1	2026-09-01	2027-01-20
6120	2	2026-09-01	2027-01-20
6121	1	2026-09-01	2027-01-20
6122	2	2026-09-01	2027-01-20
6123	1	2026-09-01	2027-01-20
6124	2	2026-09-01	2027-01-20
6125	1	2026-09-01	2027-01-20
6126	2	2026-09-01	2027-01-20
6127	1	2026-09-01	2027-01-20
6128	2	2026-09-01	2027-01-20
6129	1	2026-09-01	2027-01-20
6130	2	2026-09-01	2027-01-20
6131	1	2026-09-01	2027-01-20
6132	2	2026-09-01	2027-01-20
6133	1	2026-09-01	2027-01-20
6134	2	2026-09-01	2027-01-20
6135	1	2026-09-01	2027-01-20
6136	2	2026-09-01	2027-01-20
6137	1	2026-09-01	2027-01-20
6138	2	2026-09-01	2027-01-20
6139	1	2026-09-01	2027-01-20
6140	2	2026-09-01	2027-01-20
6141	1	2026-09-01	2027-01-20
6142	2	2026-09-01	2027-01-20
6143	1	2026-09-01	2027-01-20
6144	2	2026-09-01	2027-01-20
6145	1	2026-09-01	2027-01-20
6146	2	2026-09-01	2027-01-20
6147	1	2026-09-01	2027-01-20
6148	2	2026-09-01	2027-01-20
6149	1	2026-09-01	2027-01-20
6150	2	2026-09-01	2027-01-20
6151	1	2026-09-01	2027-01-20
6152	2	2026-09-01	2027-01-20
6153	1	2026-09-01	2027-01-20
6154	2	2026-09-01	2027-01-20
6155	1	2026-09-01	2027-01-20
6156	2	2026-09-01	2027-01-20
6157	1	2026-09-01	2027-01-20
6158	2	2026-09-01	2027-01-20
6159	1	2026-09-01	2027-01-20
6160	2	2026-09-01	2027-01-20
6161	1	2026-09-01	2027-01-20
6162	2	2026-09-01	2027-01-20
6163	1	2026-09-01	2027-01-20
6164	2	2026-09-01	2027-01-20
6165	1	2026-09-01	2027-01-20
6166	2	2026-09-01	2027-01-20
6167	1	2026-09-01	2027-01-20
6168	2	2026-09-01	2027-01-20
6169	1	2026-09-01	2027-01-20
6170	2	2026-09-01	2027-01-20
6171	1	2026-09-01	2027-01-20
6172	2	2026-09-01	2027-01-20
6173	1	2026-09-01	2027-01-20
6174	2	2026-09-01	2027-01-20
6175	1	2026-09-01	2027-01-20
6176	2	2026-09-01	2027-01-20
6177	1	2026-09-01	2027-01-20
6178	2	2026-09-01	2027-01-20
6179	1	2026-09-01	2027-01-20
6180	2	2026-09-01	2027-01-20
6181	1	2026-09-01	2027-01-20
6182	2	2026-09-01	2027-01-20
6183	1	2026-09-01	2027-01-20
6184	2	2026-09-01	2027-01-20
6185	1	2026-09-01	2027-01-20
6186	2	2026-09-01	2027-01-20
6187	1	2026-09-01	2027-01-20
6188	2	2026-09-01	2027-01-20
6189	1	2026-09-01	2027-01-20
6190	2	2026-09-01	2027-01-20
6191	1	2026-09-01	2027-01-20
6192	2	2026-09-01	2027-01-20
6193	1	2026-09-01	2027-01-20
6194	2	2026-09-01	2027-01-20
6195	1	2026-09-01	2027-01-20
6196	2	2026-09-01	2027-01-20
6197	1	2026-09-01	2027-01-20
6198	2	2026-09-01	2027-01-20
6199	1	2026-09-01	2027-01-20
6200	2	2026-09-01	2027-01-20
6201	1	2026-09-01	2027-01-20
6202	2	2026-09-01	2027-01-20
6203	1	2026-09-01	2027-01-20
6204	2	2026-09-01	2027-01-20
6205	1	2026-09-01	2027-01-20
6206	2	2026-09-01	2027-01-20
6207	1	2026-09-01	2027-01-20
6208	2	2026-09-01	2027-01-20
6209	1	2026-09-01	2027-01-20
6210	2	2026-09-01	2027-01-20
6211	1	2026-09-01	2027-01-20
6212	2	2026-09-01	2027-01-20
6213	1	2026-09-01	2027-01-20
6214	2	2026-09-01	2027-01-20
6215	1	2026-09-01	2027-01-20
6216	2	2026-09-01	2027-01-20
6217	1	2026-09-01	2027-01-20
6218	2	2026-09-01	2027-01-20
6219	1	2026-09-01	2027-01-20
6220	2	2026-09-01	2027-01-20
6221	1	2026-09-01	2027-01-20
6222	2	2026-09-01	2027-01-20
6223	1	2026-09-01	2027-01-20
6224	2	2026-09-01	2027-01-20
6225	1	2026-09-01	2027-01-20
6226	2	2026-09-01	2027-01-20
6227	1	2026-09-01	2027-01-20
6228	2	2026-09-01	2027-01-20
6229	1	2026-09-01	2027-01-20
6230	2	2026-09-01	2027-01-20
6231	1	2026-09-01	2027-01-20
6232	2	2026-09-01	2027-01-20
6233	1	2026-09-01	2027-01-20
6234	2	2026-09-01	2027-01-20
6235	1	2026-09-01	2027-01-20
6236	2	2026-09-01	2027-01-20
6237	1	2026-09-01	2027-01-20
6238	2	2026-09-01	2027-01-20
6239	1	2026-09-01	2027-01-20
6240	2	2026-09-01	2027-01-20
6241	1	2026-09-01	2027-01-20
6242	2	2026-09-01	2027-01-20
6243	1	2026-09-01	2027-01-20
6244	2	2026-09-01	2027-01-20
6245	1	2026-09-01	2027-01-20
6246	2	2026-09-01	2027-01-20
6247	1	2026-09-01	2027-01-20
6248	2	2026-09-01	2027-01-20
6249	1	2026-09-01	2027-01-20
6250	2	2026-09-01	2027-01-20
6251	1	2026-09-01	2027-01-20
6252	2	2026-09-01	2027-01-20
6253	1	2026-09-01	2027-01-20
6254	2	2026-09-01	2027-01-20
6255	1	2026-09-01	2027-01-20
6256	2	2026-09-01	2027-01-20
6257	1	2026-09-01	2027-01-20
6258	2	2026-09-01	2027-01-20
6259	1	2026-09-01	2027-01-20
6260	2	2026-09-01	2027-01-20
6261	1	2026-09-01	2027-01-20
6262	2	2026-09-01	2027-01-20
6263	1	2026-09-01	2027-01-20
6264	2	2026-09-01	2027-01-20
6265	1	2026-09-01	2027-01-20
6266	2	2026-09-01	2027-01-20
6267	1	2026-09-01	2027-01-20
6268	2	2026-09-01	2027-01-20
6269	1	2026-09-01	2027-01-20
6270	2	2026-09-01	2027-01-20
6271	1	2026-09-01	2027-01-20
6272	2	2026-09-01	2027-01-20
6273	1	2026-09-01	2027-01-20
6274	2	2026-09-01	2027-01-20
6275	1	2026-09-01	2027-01-20
6276	2	2026-09-01	2027-01-20
6277	1	2026-09-01	2027-01-20
6278	2	2026-09-01	2027-01-20
6279	1	2026-09-01	2027-01-20
6280	2	2026-09-01	2027-01-20
6281	1	2026-09-01	2027-01-20
6282	2	2026-09-01	2027-01-20
6283	1	2026-09-01	2027-01-20
6284	2	2026-09-01	2027-01-20
6285	1	2026-09-01	2027-01-20
6286	2	2026-09-01	2027-01-20
6287	1	2026-09-01	2027-01-20
6288	2	2026-09-01	2027-01-20
6289	1	2026-09-01	2027-01-20
6290	2	2026-09-01	2027-01-20
6291	1	2026-09-01	2027-01-20
6292	2	2026-09-01	2027-01-20
6293	1	2026-09-01	2027-01-20
6294	2	2026-09-01	2027-01-20
6295	1	2026-09-01	2027-01-20
6296	2	2026-09-01	2027-01-20
6297	1	2026-09-01	2027-01-20
6298	2	2026-09-01	2027-01-20
6299	1	2026-09-01	2027-01-20
6300	2	2026-09-01	2027-01-20
6301	1	2026-09-01	2027-01-20
6302	2	2026-09-01	2027-01-20
6303	1	2026-09-01	2027-01-20
6304	2	2026-09-01	2027-01-20
6305	1	2026-09-01	2027-01-20
6306	2	2026-09-01	2027-01-20
6307	1	2026-09-01	2027-01-20
6308	2	2026-09-01	2027-01-20
6309	1	2026-09-01	2027-01-20
6310	2	2026-09-01	2027-01-20
6311	1	2026-09-01	2027-01-20
6312	2	2026-09-01	2027-01-20
6313	1	2026-09-01	2027-01-20
6314	2	2026-09-01	2027-01-20
6315	1	2026-09-01	2027-01-20
6316	2	2026-09-01	2027-01-20
6317	1	2026-09-01	2027-01-20
6318	2	2026-09-01	2027-01-20
6319	1	2026-09-01	2027-01-20
6320	2	2026-09-01	2027-01-20
6321	1	2026-09-01	2027-01-20
6322	2	2026-09-01	2027-01-20
6323	1	2026-09-01	2027-01-20
6324	2	2026-09-01	2027-01-20
6325	1	2026-09-01	2027-01-20
6326	2	2026-09-01	2027-01-20
6327	1	2026-09-01	2027-01-20
6328	2	2026-09-01	2027-01-20
6329	1	2026-09-01	2027-01-20
6330	2	2026-09-01	2027-01-20
6331	1	2026-09-01	2027-01-20
6332	2	2026-09-01	2027-01-20
6333	1	2026-09-01	2027-01-20
6334	2	2026-09-01	2027-01-20
6335	1	2026-09-01	2027-01-20
6336	2	2026-09-01	2027-01-20
6337	1	2026-09-01	2027-01-20
6338	2	2026-09-01	2027-01-20
6339	1	2026-09-01	2027-01-20
6340	2	2026-09-01	2027-01-20
6341	1	2026-09-01	2027-01-20
6342	2	2026-09-01	2027-01-20
6343	1	2026-09-01	2027-01-20
6344	2	2026-09-01	2027-01-20
6345	1	2026-09-01	2027-01-20
6346	2	2026-09-01	2027-01-20
6347	1	2026-09-01	2027-01-20
6348	2	2026-09-01	2027-01-20
6349	1	2026-09-01	2027-01-20
6350	2	2026-09-01	2027-01-20
6351	1	2026-09-01	2027-01-20
6352	2	2026-09-01	2027-01-20
6353	1	2026-09-01	2027-01-20
6354	2	2026-09-01	2027-01-20
6355	1	2026-09-01	2027-01-20
6356	2	2026-09-01	2027-01-20
6357	1	2026-09-01	2027-01-20
6358	2	2026-09-01	2027-01-20
6359	1	2026-09-01	2027-01-20
6360	2	2026-09-01	2027-01-20
6361	1	2026-09-01	2027-01-20
6362	2	2026-09-01	2027-01-20
6363	1	2026-09-01	2027-01-20
6364	2	2026-09-01	2027-01-20
6365	1	2026-09-01	2027-01-20
6366	2	2026-09-01	2027-01-20
6367	1	2026-09-01	2027-01-20
6368	2	2026-09-01	2027-01-20
6369	1	2026-09-01	2027-01-20
6370	2	2026-09-01	2027-01-20
6371	1	2026-09-01	2027-01-20
6372	2	2026-09-01	2027-01-20
6373	1	2026-09-01	2027-01-20
6374	2	2026-09-01	2027-01-20
6375	1	2026-09-01	2027-01-20
6376	2	2026-09-01	2027-01-20
6377	1	2026-09-01	2027-01-20
6378	2	2026-09-01	2027-01-20
6379	1	2026-09-01	2027-01-20
6380	2	2026-09-01	2027-01-20
6381	1	2026-09-01	2027-01-20
6382	2	2026-09-01	2027-01-20
6383	1	2026-09-01	2027-01-20
6384	2	2026-09-01	2027-01-20
6385	1	2026-09-01	2027-01-20
6386	2	2026-09-01	2027-01-20
6387	1	2026-09-01	2027-01-20
6388	2	2026-09-01	2027-01-20
6389	1	2026-09-01	2027-01-20
6390	2	2026-09-01	2027-01-20
6391	1	2026-09-01	2027-01-20
6392	2	2026-09-01	2027-01-20
6393	1	2026-09-01	2027-01-20
6394	2	2026-09-01	2027-01-20
6395	1	2026-09-01	2027-01-20
6396	2	2026-09-01	2027-01-20
6397	1	2026-09-01	2027-01-20
6398	2	2026-09-01	2027-01-20
6399	1	2026-09-01	2027-01-20
6400	2	2026-09-01	2027-01-20
6401	1	2026-09-01	2027-01-20
6402	2	2026-09-01	2027-01-20
6403	1	2026-09-01	2027-01-20
6404	2	2026-09-01	2027-01-20
6405	1	2026-09-01	2027-01-20
6406	2	2026-09-01	2027-01-20
6407	1	2026-09-01	2027-01-20
6408	2	2026-09-01	2027-01-20
6409	1	2026-09-01	2027-01-20
6410	2	2026-09-01	2027-01-20
6411	1	2026-09-01	2027-01-20
6412	2	2026-09-01	2027-01-20
6413	1	2026-09-01	2027-01-20
6414	2	2026-09-01	2027-01-20
6415	1	2026-09-01	2027-01-20
6416	2	2026-09-01	2027-01-20
6417	1	2026-09-01	2027-01-20
6418	2	2026-09-01	2027-01-20
6419	1	2026-09-01	2027-01-20
6420	2	2026-09-01	2027-01-20
6421	1	2026-09-01	2027-01-20
6422	2	2026-09-01	2027-01-20
6423	1	2026-09-01	2027-01-20
6424	2	2026-09-01	2027-01-20
6425	1	2026-09-01	2027-01-20
6426	2	2026-09-01	2027-01-20
6427	1	2026-09-01	2027-01-20
6428	2	2026-09-01	2027-01-20
6429	1	2026-09-01	2027-01-20
6430	2	2026-09-01	2027-01-20
6431	1	2026-09-01	2027-01-20
6432	2	2026-09-01	2027-01-20
6433	1	2026-09-01	2027-01-20
6434	2	2026-09-01	2027-01-20
6435	1	2026-09-01	2027-01-20
6436	2	2026-09-01	2027-01-20
6437	1	2026-09-01	2027-01-20
6438	2	2026-09-01	2027-01-20
6439	1	2026-09-01	2027-01-20
6440	2	2026-09-01	2027-01-20
6441	1	2026-09-01	2027-01-20
6442	2	2026-09-01	2027-01-20
6443	1	2026-09-01	2027-01-20
6444	2	2026-09-01	2027-01-20
6445	1	2026-09-01	2027-01-20
6446	2	2026-09-01	2027-01-20
6447	1	2026-09-01	2027-01-20
6448	2	2026-09-01	2027-01-20
6449	1	2026-09-01	2027-01-20
6450	2	2026-09-01	2027-01-20
6451	1	2026-09-01	2027-01-20
6452	2	2026-09-01	2027-01-20
6453	1	2026-09-01	2027-01-20
6454	2	2026-09-01	2027-01-20
6455	1	2026-09-01	2027-01-20
6456	2	2026-09-01	2027-01-20
6457	1	2026-09-01	2027-01-20
6458	2	2026-09-01	2027-01-20
6459	1	2026-09-01	2027-01-20
6460	2	2026-09-01	2027-01-20
6461	1	2026-09-01	2027-01-20
6462	2	2026-09-01	2027-01-20
6463	1	2026-09-01	2027-01-20
6464	2	2026-09-01	2027-01-20
6465	1	2026-09-01	2027-01-20
6466	2	2026-09-01	2027-01-20
6467	1	2026-09-01	2027-01-20
6468	2	2026-09-01	2027-01-20
6469	1	2026-09-01	2027-01-20
6470	2	2026-09-01	2027-01-20
6471	1	2026-09-01	2027-01-20
6472	2	2026-09-01	2027-01-20
6473	1	2026-09-01	2027-01-20
6474	2	2026-09-01	2027-01-20
6475	1	2026-09-01	2027-01-20
6476	2	2026-09-01	2027-01-20
6477	1	2026-09-01	2027-01-20
6478	2	2026-09-01	2027-01-20
6479	1	2026-09-01	2027-01-20
6480	2	2026-09-01	2027-01-20
6481	1	2026-09-01	2027-01-20
6482	2	2026-09-01	2027-01-20
6483	1	2026-09-01	2027-01-20
6484	2	2026-09-01	2027-01-20
6485	1	2026-09-01	2027-01-20
6486	2	2026-09-01	2027-01-20
6487	1	2026-09-01	2027-01-20
6488	2	2026-09-01	2027-01-20
6489	1	2026-09-01	2027-01-20
6490	2	2026-09-01	2027-01-20
6491	1	2026-09-01	2027-01-20
6492	2	2026-09-01	2027-01-20
6493	1	2026-09-01	2027-01-20
6494	2	2026-09-01	2027-01-20
6495	1	2026-09-01	2027-01-20
6496	2	2026-09-01	2027-01-20
6497	1	2026-09-01	2027-01-20
6498	2	2026-09-01	2027-01-20
6499	1	2026-09-01	2027-01-20
6500	2	2026-09-01	2027-01-20
6501	1	2026-09-01	2027-01-20
6502	2	2026-09-01	2027-01-20
6503	1	2026-09-01	2027-01-20
6504	2	2026-09-01	2027-01-20
6505	1	2026-09-01	2027-01-20
6506	2	2026-09-01	2027-01-20
6507	1	2026-09-01	2027-01-20
6508	2	2026-09-01	2027-01-20
6509	1	2026-09-01	2027-01-20
6510	2	2026-09-01	2027-01-20
6511	1	2026-09-01	2027-01-20
6512	2	2026-09-01	2027-01-20
6513	1	2026-09-01	2027-01-20
6514	2	2026-09-01	2027-01-20
6515	1	2026-09-01	2027-01-20
6516	2	2026-09-01	2027-01-20
6517	1	2026-09-01	2027-01-20
6518	2	2026-09-01	2027-01-20
6519	1	2026-09-01	2027-01-20
6520	2	2026-09-01	2027-01-20
6521	1	2026-09-01	2027-01-20
6522	2	2026-09-01	2027-01-20
6523	1	2026-09-01	2027-01-20
6524	2	2026-09-01	2027-01-20
6525	1	2026-09-01	2027-01-20
6526	2	2026-09-01	2027-01-20
6527	1	2026-09-01	2027-01-20
6528	2	2026-09-01	2027-01-20
6529	1	2026-09-01	2027-01-20
6530	2	2026-09-01	2027-01-20
6531	1	2026-09-01	2027-01-20
6532	2	2026-09-01	2027-01-20
6533	1	2026-09-01	2027-01-20
6534	2	2026-09-01	2027-01-20
6535	1	2026-09-01	2027-01-20
6536	2	2026-09-01	2027-01-20
6537	1	2026-09-01	2027-01-20
6538	2	2026-09-01	2027-01-20
6539	1	2026-09-01	2027-01-20
6540	2	2026-09-01	2027-01-20
6541	1	2026-09-01	2027-01-20
6542	2	2026-09-01	2027-01-20
6543	1	2026-09-01	2027-01-20
6544	2	2026-09-01	2027-01-20
6545	1	2026-09-01	2027-01-20
6546	2	2026-09-01	2027-01-20
6547	1	2026-09-01	2027-01-20
6548	2	2026-09-01	2027-01-20
6549	1	2026-09-01	2027-01-20
6550	2	2026-09-01	2027-01-20
6551	1	2026-09-01	2027-01-20
6552	2	2026-09-01	2027-01-20
6553	1	2026-09-01	2027-01-20
6554	2	2026-09-01	2027-01-20
6555	1	2026-09-01	2027-01-20
6556	2	2026-09-01	2027-01-20
6557	1	2026-09-01	2027-01-20
6558	2	2026-09-01	2027-01-20
6559	1	2026-09-01	2027-01-20
6560	2	2026-09-01	2027-01-20
6561	1	2026-09-01	2027-01-20
6562	2	2026-09-01	2027-01-20
6563	1	2026-09-01	2027-01-20
6564	2	2026-09-01	2027-01-20
6565	1	2026-09-01	2027-01-20
6566	2	2026-09-01	2027-01-20
6567	1	2026-09-01	2027-01-20
6568	2	2026-09-01	2027-01-20
6569	1	2026-09-01	2027-01-20
6570	2	2026-09-01	2027-01-20
6571	1	2026-09-01	2027-01-20
6572	2	2026-09-01	2027-01-20
6573	1	2026-09-01	2027-01-20
6574	2	2026-09-01	2027-01-20
6575	1	2026-09-01	2027-01-20
6576	2	2026-09-01	2027-01-20
6577	1	2026-09-01	2027-01-20
6578	2	2026-09-01	2027-01-20
6579	1	2026-09-01	2027-01-20
6580	2	2026-09-01	2027-01-20
6581	1	2026-09-01	2027-01-20
6582	2	2026-09-01	2027-01-20
6583	1	2026-09-01	2027-01-20
6584	2	2026-09-01	2027-01-20
6585	1	2026-09-01	2027-01-20
6586	2	2026-09-01	2027-01-20
6587	1	2026-09-01	2027-01-20
6588	2	2026-09-01	2027-01-20
6589	1	2026-09-01	2027-01-20
6590	2	2026-09-01	2027-01-20
6591	1	2026-09-01	2027-01-20
6592	2	2026-09-01	2027-01-20
6593	1	2026-09-01	2027-01-20
6594	2	2026-09-01	2027-01-20
6595	1	2026-09-01	2027-01-20
6596	2	2026-09-01	2027-01-20
6597	1	2026-09-01	2027-01-20
6598	2	2026-09-01	2027-01-20
6599	1	2026-09-01	2027-01-20
6600	2	2026-09-01	2027-01-20
6601	1	2026-09-01	2027-01-20
6602	2	2026-09-01	2027-01-20
6603	1	2026-09-01	2027-01-20
6604	2	2026-09-01	2027-01-20
6605	1	2026-09-01	2027-01-20
6606	2	2026-09-01	2027-01-20
6607	1	2026-09-01	2027-01-20
6608	2	2026-09-01	2027-01-20
6609	1	2026-09-01	2027-01-20
6610	2	2026-09-01	2027-01-20
6611	1	2026-09-01	2027-01-20
6612	2	2026-09-01	2027-01-20
6613	1	2026-09-01	2027-01-20
6614	2	2026-09-01	2027-01-20
6615	1	2026-09-01	2027-01-20
6616	2	2026-09-01	2027-01-20
6617	1	2026-09-01	2027-01-20
6618	2	2026-09-01	2027-01-20
6619	1	2026-09-01	2027-01-20
6620	2	2026-09-01	2027-01-20
6621	1	2026-09-01	2027-01-20
6622	2	2026-09-01	2027-01-20
6623	1	2026-09-01	2027-01-20
6624	2	2026-09-01	2027-01-20
6625	1	2026-09-01	2027-01-20
6626	2	2026-09-01	2027-01-20
6627	1	2026-09-01	2027-01-20
6628	2	2026-09-01	2027-01-20
6629	1	2026-09-01	2027-01-20
6630	2	2026-09-01	2027-01-20
6631	1	2026-09-01	2027-01-20
6632	2	2026-09-01	2027-01-20
6633	1	2026-09-01	2027-01-20
6634	2	2026-09-01	2027-01-20
6635	1	2026-09-01	2027-01-20
6636	2	2026-09-01	2027-01-20
6637	1	2026-09-01	2027-01-20
6638	2	2026-09-01	2027-01-20
6639	1	2026-09-01	2027-01-20
6640	2	2026-09-01	2027-01-20
6641	1	2026-09-01	2027-01-20
6642	2	2026-09-01	2027-01-20
6643	1	2026-09-01	2027-01-20
6644	2	2026-09-01	2027-01-20
6645	1	2026-09-01	2027-01-20
6646	2	2026-09-01	2027-01-20
6647	1	2026-09-01	2027-01-20
6648	2	2026-09-01	2027-01-20
6649	1	2026-09-01	2027-01-20
6650	2	2026-09-01	2027-01-20
6651	1	2026-09-01	2027-01-20
6652	2	2026-09-01	2027-01-20
6653	1	2026-09-01	2027-01-20
6654	2	2026-09-01	2027-01-20
6655	1	2026-09-01	2027-01-20
6656	2	2026-09-01	2027-01-20
6657	1	2026-09-01	2027-01-20
6658	2	2026-09-01	2027-01-20
6659	1	2026-09-01	2027-01-20
6660	2	2026-09-01	2027-01-20
6661	1	2026-09-01	2027-01-20
6662	2	2026-09-01	2027-01-20
6663	1	2026-09-01	2027-01-20
6664	2	2026-09-01	2027-01-20
6665	1	2026-09-01	2027-01-20
6666	2	2026-09-01	2027-01-20
6667	1	2026-09-01	2027-01-20
6668	2	2026-09-01	2027-01-20
6669	1	2026-09-01	2027-01-20
6670	2	2026-09-01	2027-01-20
6671	1	2026-09-01	2027-01-20
6672	2	2026-09-01	2027-01-20
6673	1	2026-09-01	2027-01-20
6674	2	2026-09-01	2027-01-20
6675	1	2026-09-01	2027-01-20
6676	2	2026-09-01	2027-01-20
6677	1	2026-09-01	2027-01-20
6678	2	2026-09-01	2027-01-20
6679	1	2026-09-01	2027-01-20
6680	2	2026-09-01	2027-01-20
6681	1	2026-09-01	2027-01-20
6682	2	2026-09-01	2027-01-20
6683	1	2026-09-01	2027-01-20
6684	2	2026-09-01	2027-01-20
6685	1	2026-09-01	2027-01-20
6686	2	2026-09-01	2027-01-20
6687	1	2026-09-01	2027-01-20
6688	2	2026-09-01	2027-01-20
6689	1	2026-09-01	2027-01-20
6690	2	2026-09-01	2027-01-20
6691	1	2026-09-01	2027-01-20
6692	2	2026-09-01	2027-01-20
6693	1	2026-09-01	2027-01-20
6694	2	2026-09-01	2027-01-20
6695	1	2026-09-01	2027-01-20
6696	2	2026-09-01	2027-01-20
6697	1	2026-09-01	2027-01-20
6698	2	2026-09-01	2027-01-20
6699	1	2026-09-01	2027-01-20
6700	2	2026-09-01	2027-01-20
6701	1	2026-09-01	2027-01-20
6702	2	2026-09-01	2027-01-20
6703	1	2026-09-01	2027-01-20
6704	2	2026-09-01	2027-01-20
6705	1	2026-09-01	2027-01-20
6706	2	2026-09-01	2027-01-20
6707	1	2026-09-01	2027-01-20
6708	2	2026-09-01	2027-01-20
6709	1	2026-09-01	2027-01-20
6710	2	2026-09-01	2027-01-20
6711	1	2026-09-01	2027-01-20
6712	2	2026-09-01	2027-01-20
6713	1	2026-09-01	2027-01-20
6714	2	2026-09-01	2027-01-20
6715	1	2026-09-01	2027-01-20
6716	2	2026-09-01	2027-01-20
6717	1	2026-09-01	2027-01-20
6718	2	2026-09-01	2027-01-20
6719	1	2026-09-01	2027-01-20
6720	2	2026-09-01	2027-01-20
6721	1	2026-09-01	2027-01-20
6722	2	2026-09-01	2027-01-20
6723	1	2026-09-01	2027-01-20
6724	2	2026-09-01	2027-01-20
6725	1	2026-09-01	2027-01-20
6726	2	2026-09-01	2027-01-20
6727	1	2026-09-01	2027-01-20
6728	2	2026-09-01	2027-01-20
6729	1	2026-09-01	2027-01-20
6730	2	2026-09-01	2027-01-20
6731	1	2026-09-01	2027-01-20
6732	2	2026-09-01	2027-01-20
6733	1	2026-09-01	2027-01-20
6734	2	2026-09-01	2027-01-20
6735	1	2026-09-01	2027-01-20
6736	2	2026-09-01	2027-01-20
6737	1	2026-09-01	2027-01-20
6738	2	2026-09-01	2027-01-20
6739	1	2026-09-01	2027-01-20
6740	2	2026-09-01	2027-01-20
6741	1	2026-09-01	2027-01-20
6742	2	2026-09-01	2027-01-20
6743	1	2026-09-01	2027-01-20
6744	2	2026-09-01	2027-01-20
6745	1	2026-09-01	2027-01-20
6746	2	2026-09-01	2027-01-20
6747	1	2026-09-01	2027-01-20
6748	2	2026-09-01	2027-01-20
6749	1	2026-09-01	2027-01-20
6750	2	2026-09-01	2027-01-20
6751	1	2026-09-01	2027-01-20
6752	2	2026-09-01	2027-01-20
6753	1	2026-09-01	2027-01-20
6754	2	2026-09-01	2027-01-20
6755	1	2026-09-01	2027-01-20
6756	2	2026-09-01	2027-01-20
6757	1	2026-09-01	2027-01-20
6758	2	2026-09-01	2027-01-20
6759	1	2026-09-01	2027-01-20
6760	2	2026-09-01	2027-01-20
6761	1	2026-09-01	2027-01-20
6762	2	2026-09-01	2027-01-20
6763	1	2026-09-01	2027-01-20
6764	2	2026-09-01	2027-01-20
6765	1	2026-09-01	2027-01-20
6766	2	2026-09-01	2027-01-20
6767	1	2026-09-01	2027-01-20
6768	2	2026-09-01	2027-01-20
6769	1	2026-09-01	2027-01-20
6770	2	2026-09-01	2027-01-20
6771	1	2026-09-01	2027-01-20
6772	2	2026-09-01	2027-01-20
6773	1	2026-09-01	2027-01-20
6774	2	2026-09-01	2027-01-20
6775	1	2026-09-01	2027-01-20
6776	2	2026-09-01	2027-01-20
6777	1	2026-09-01	2027-01-20
6778	2	2026-09-01	2027-01-20
6779	1	2026-09-01	2027-01-20
6780	2	2026-09-01	2027-01-20
6781	1	2026-09-01	2027-01-20
6782	2	2026-09-01	2027-01-20
6783	1	2026-09-01	2027-01-20
6784	2	2026-09-01	2027-01-20
6785	1	2026-09-01	2027-01-20
6786	2	2026-09-01	2027-01-20
6787	1	2026-09-01	2027-01-20
6788	2	2026-09-01	2027-01-20
6789	1	2026-09-01	2027-01-20
6790	2	2026-09-01	2027-01-20
6791	1	2026-09-01	2027-01-20
6792	2	2026-09-01	2027-01-20
6793	1	2026-09-01	2027-01-20
6794	2	2026-09-01	2027-01-20
6795	1	2026-09-01	2027-01-20
6796	2	2026-09-01	2027-01-20
6797	1	2026-09-01	2027-01-20
6798	2	2026-09-01	2027-01-20
6799	1	2026-09-01	2027-01-20
6800	2	2026-09-01	2027-01-20
6801	1	2026-09-01	2027-01-20
6802	2	2026-09-01	2027-01-20
6803	1	2026-09-01	2027-01-20
6804	2	2026-09-01	2027-01-20
6805	1	2026-09-01	2027-01-20
6806	2	2026-09-01	2027-01-20
6807	1	2026-09-01	2027-01-20
6808	2	2026-09-01	2027-01-20
6809	1	2026-09-01	2027-01-20
6810	2	2026-09-01	2027-01-20
6811	1	2026-09-01	2027-01-20
6812	2	2026-09-01	2027-01-20
6813	1	2026-09-01	2027-01-20
6814	2	2026-09-01	2027-01-20
6815	1	2026-09-01	2027-01-20
6816	2	2026-09-01	2027-01-20
6817	1	2026-09-01	2027-01-20
6818	2	2026-09-01	2027-01-20
6819	1	2026-09-01	2027-01-20
6820	2	2026-09-01	2027-01-20
6821	1	2026-09-01	2027-01-20
6822	2	2026-09-01	2027-01-20
6823	1	2026-09-01	2027-01-20
6824	2	2026-09-01	2027-01-20
6825	1	2026-09-01	2027-01-20
6826	2	2026-09-01	2027-01-20
6827	1	2026-09-01	2027-01-20
6828	2	2026-09-01	2027-01-20
6829	1	2026-09-01	2027-01-20
6830	2	2026-09-01	2027-01-20
6831	1	2026-09-01	2027-01-20
6832	2	2026-09-01	2027-01-20
6833	1	2026-09-01	2027-01-20
6834	2	2026-09-01	2027-01-20
6835	1	2026-09-01	2027-01-20
6836	2	2026-09-01	2027-01-20
6837	1	2026-09-01	2027-01-20
6838	2	2026-09-01	2027-01-20
6839	1	2026-09-01	2027-01-20
6840	2	2026-09-01	2027-01-20
6841	1	2026-09-01	2027-01-20
6842	2	2026-09-01	2027-01-20
6843	1	2026-09-01	2027-01-20
6844	2	2026-09-01	2027-01-20
6845	1	2026-09-01	2027-01-20
6846	2	2026-09-01	2027-01-20
6847	1	2026-09-01	2027-01-20
6848	2	2026-09-01	2027-01-20
6849	1	2026-09-01	2027-01-20
6850	2	2026-09-01	2027-01-20
6851	1	2026-09-01	2027-01-20
6852	2	2026-09-01	2027-01-20
6853	1	2026-09-01	2027-01-20
6854	2	2026-09-01	2027-01-20
6855	1	2026-09-01	2027-01-20
6856	2	2026-09-01	2027-01-20
6857	1	2026-09-01	2027-01-20
6858	2	2026-09-01	2027-01-20
6859	1	2026-09-01	2027-01-20
6860	2	2026-09-01	2027-01-20
6861	1	2026-09-01	2027-01-20
6862	2	2026-09-01	2027-01-20
6863	1	2026-09-01	2027-01-20
6864	2	2026-09-01	2027-01-20
6865	1	2026-09-01	2027-01-20
6866	2	2026-09-01	2027-01-20
6867	1	2026-09-01	2027-01-20
6868	2	2026-09-01	2027-01-20
6869	1	2026-09-01	2027-01-20
6870	2	2026-09-01	2027-01-20
6871	1	2026-09-01	2027-01-20
6872	2	2026-09-01	2027-01-20
6873	1	2026-09-01	2027-01-20
6874	2	2026-09-01	2027-01-20
6875	1	2026-09-01	2027-01-20
6876	2	2026-09-01	2027-01-20
6877	1	2026-09-01	2027-01-20
6878	2	2026-09-01	2027-01-20
6879	1	2026-09-01	2027-01-20
6880	2	2026-09-01	2027-01-20
6881	1	2026-09-01	2027-01-20
6882	2	2026-09-01	2027-01-20
6883	1	2026-09-01	2027-01-20
6884	2	2026-09-01	2027-01-20
6885	1	2026-09-01	2027-01-20
6886	2	2026-09-01	2027-01-20
6887	1	2026-09-01	2027-01-20
6888	2	2026-09-01	2027-01-20
6889	1	2026-09-01	2027-01-20
6890	2	2026-09-01	2027-01-20
6891	1	2026-09-01	2027-01-20
6892	2	2026-09-01	2027-01-20
6893	1	2026-09-01	2027-01-20
6894	2	2026-09-01	2027-01-20
6895	1	2026-09-01	2027-01-20
6896	2	2026-09-01	2027-01-20
6897	1	2026-09-01	2027-01-20
6898	2	2026-09-01	2027-01-20
6899	1	2026-09-01	2027-01-20
6900	2	2026-09-01	2027-01-20
6901	1	2026-09-01	2027-01-20
6902	2	2026-09-01	2027-01-20
6903	1	2026-09-01	2027-01-20
6904	2	2026-09-01	2027-01-20
6905	1	2026-09-01	2027-01-20
6906	2	2026-09-01	2027-01-20
6907	1	2026-09-01	2027-01-20
6908	2	2026-09-01	2027-01-20
6909	1	2026-09-01	2027-01-20
6910	2	2026-09-01	2027-01-20
6911	1	2026-09-01	2027-01-20
6912	2	2026-09-01	2027-01-20
6913	1	2026-09-01	2027-01-20
6914	2	2026-09-01	2027-01-20
6915	1	2026-09-01	2027-01-20
6916	2	2026-09-01	2027-01-20
6917	1	2026-09-01	2027-01-20
6918	2	2026-09-01	2027-01-20
6919	1	2026-09-01	2027-01-20
6920	2	2026-09-01	2027-01-20
6921	1	2026-09-01	2027-01-20
6922	2	2026-09-01	2027-01-20
6923	1	2026-09-01	2027-01-20
6924	2	2026-09-01	2027-01-20
6925	1	2026-09-01	2027-01-20
6926	2	2026-09-01	2027-01-20
6927	1	2026-09-01	2027-01-20
6928	2	2026-09-01	2027-01-20
6929	1	2026-09-01	2027-01-20
6930	2	2026-09-01	2027-01-20
6931	1	2026-09-01	2027-01-20
6932	2	2026-09-01	2027-01-20
6933	1	2026-09-01	2027-01-20
6934	2	2026-09-01	2027-01-20
6935	1	2026-09-01	2027-01-20
6936	2	2026-09-01	2027-01-20
6937	1	2026-09-01	2027-01-20
6938	2	2026-09-01	2027-01-20
6939	1	2026-09-01	2027-01-20
6940	2	2026-09-01	2027-01-20
6941	1	2026-09-01	2027-01-20
6942	2	2026-09-01	2027-01-20
6943	1	2026-09-01	2027-01-20
6944	2	2026-09-01	2027-01-20
6945	1	2026-09-01	2027-01-20
6946	2	2026-09-01	2027-01-20
6947	1	2026-09-01	2027-01-20
6948	2	2026-09-01	2027-01-20
6949	1	2026-09-01	2027-01-20
6950	2	2026-09-01	2027-01-20
6951	1	2026-09-01	2027-01-20
6952	2	2026-09-01	2027-01-20
6953	1	2026-09-01	2027-01-20
6954	2	2026-09-01	2027-01-20
6955	1	2026-09-01	2027-01-20
6956	2	2026-09-01	2027-01-20
6957	1	2026-09-01	2027-01-20
6958	2	2026-09-01	2027-01-20
6959	1	2026-09-01	2027-01-20
6960	2	2026-09-01	2027-01-20
6961	1	2026-09-01	2027-01-20
6962	2	2026-09-01	2027-01-20
6963	1	2026-09-01	2027-01-20
6964	2	2026-09-01	2027-01-20
6965	1	2026-09-01	2027-01-20
6966	2	2026-09-01	2027-01-20
6967	1	2026-09-01	2027-01-20
6968	2	2026-09-01	2027-01-20
6969	1	2026-09-01	2027-01-20
6970	2	2026-09-01	2027-01-20
6971	1	2026-09-01	2027-01-20
6972	2	2026-09-01	2027-01-20
6973	1	2026-09-01	2027-01-20
6974	2	2026-09-01	2027-01-20
6975	1	2026-09-01	2027-01-20
6976	2	2026-09-01	2027-01-20
6977	1	2026-09-01	2027-01-20
6978	2	2026-09-01	2027-01-20
6979	1	2026-09-01	2027-01-20
6980	2	2026-09-01	2027-01-20
6981	1	2026-09-01	2027-01-20
6982	2	2026-09-01	2027-01-20
6983	1	2026-09-01	2027-01-20
6984	2	2026-09-01	2027-01-20
6985	1	2026-09-01	2027-01-20
6986	2	2026-09-01	2027-01-20
6987	1	2026-09-01	2027-01-20
6988	2	2026-09-01	2027-01-20
6989	1	2026-09-01	2027-01-20
6990	2	2026-09-01	2027-01-20
6991	1	2026-09-01	2027-01-20
6992	2	2026-09-01	2027-01-20
6993	1	2026-09-01	2027-01-20
6994	2	2026-09-01	2027-01-20
6995	1	2026-09-01	2027-01-20
6996	2	2026-09-01	2027-01-20
6997	1	2026-09-01	2027-01-20
6998	2	2026-09-01	2027-01-20
6999	1	2026-09-01	2027-01-20
7000	2	2026-09-01	2027-01-20
7001	1	2026-09-01	2027-01-20
7002	2	2026-09-01	2027-01-20
7003	1	2026-09-01	2027-01-20
7004	2	2026-09-01	2027-01-20
7005	1	2026-09-01	2027-01-20
7006	2	2026-09-01	2027-01-20
7007	1	2026-09-01	2027-01-20
7008	2	2026-09-01	2027-01-20
7009	1	2026-09-01	2027-01-20
7010	2	2026-09-01	2027-01-20
7011	1	2026-09-01	2027-01-20
7012	2	2026-09-01	2027-01-20
7013	1	2026-09-01	2027-01-20
7014	2	2026-09-01	2027-01-20
7015	1	2026-09-01	2027-01-20
7016	2	2026-09-01	2027-01-20
7017	1	2026-09-01	2027-01-20
7018	2	2026-09-01	2027-01-20
7019	1	2026-09-01	2027-01-20
7020	2	2026-09-01	2027-01-20
7021	1	2026-09-01	2027-01-20
7022	2	2026-09-01	2027-01-20
7023	1	2026-09-01	2027-01-20
7024	2	2026-09-01	2027-01-20
7025	1	2026-09-01	2027-01-20
7026	2	2026-09-01	2027-01-20
7027	1	2026-09-01	2027-01-20
7028	2	2026-09-01	2027-01-20
7029	1	2026-09-01	2027-01-20
7030	2	2026-09-01	2027-01-20
7031	1	2026-09-01	2027-01-20
7032	2	2026-09-01	2027-01-20
7033	1	2026-09-01	2027-01-20
7034	2	2026-09-01	2027-01-20
7035	1	2026-09-01	2027-01-20
7036	2	2026-09-01	2027-01-20
7037	1	2026-09-01	2027-01-20
7038	2	2026-09-01	2027-01-20
7039	1	2026-09-01	2027-01-20
7040	2	2026-09-01	2027-01-20
7041	1	2026-09-01	2027-01-20
7042	2	2026-09-01	2027-01-20
7043	1	2026-09-01	2027-01-20
7044	2	2026-09-01	2027-01-20
7045	1	2026-09-01	2027-01-20
7046	2	2026-09-01	2027-01-20
7047	1	2026-09-01	2027-01-20
7048	2	2026-09-01	2027-01-20
7049	1	2026-09-01	2027-01-20
7050	2	2026-09-01	2027-01-20
7051	1	2026-09-01	2027-01-20
7052	2	2026-09-01	2027-01-20
7053	1	2026-09-01	2027-01-20
7054	2	2026-09-01	2027-01-20
7055	1	2026-09-01	2027-01-20
7056	2	2026-09-01	2027-01-20
7057	1	2026-09-01	2027-01-20
7058	2	2026-09-01	2027-01-20
7059	1	2026-09-01	2027-01-20
7060	2	2026-09-01	2027-01-20
7061	1	2026-09-01	2027-01-20
7062	2	2026-09-01	2027-01-20
7063	1	2026-09-01	2027-01-20
7064	2	2026-09-01	2027-01-20
7065	1	2026-09-01	2027-01-20
7066	2	2026-09-01	2027-01-20
7067	1	2026-09-01	2027-01-20
7068	2	2026-09-01	2027-01-20
7069	1	2026-09-01	2027-01-20
7070	2	2026-09-01	2027-01-20
7071	1	2026-09-01	2027-01-20
7072	2	2026-09-01	2027-01-20
7073	1	2026-09-01	2027-01-20
7074	2	2026-09-01	2027-01-20
7075	1	2026-09-01	2027-01-20
7076	2	2026-09-01	2027-01-20
7077	1	2026-09-01	2027-01-20
7078	2	2026-09-01	2027-01-20
7079	1	2026-09-01	2027-01-20
7080	2	2026-09-01	2027-01-20
7081	1	2026-09-01	2027-01-20
7082	2	2026-09-01	2027-01-20
7083	1	2026-09-01	2027-01-20
7084	2	2026-09-01	2027-01-20
7085	1	2026-09-01	2027-01-20
7086	2	2026-09-01	2027-01-20
7087	1	2026-09-01	2027-01-20
7088	2	2026-09-01	2027-01-20
7089	1	2026-09-01	2027-01-20
7090	2	2026-09-01	2027-01-20
7091	1	2026-09-01	2027-01-20
7092	2	2026-09-01	2027-01-20
7093	1	2026-09-01	2027-01-20
7094	2	2026-09-01	2027-01-20
7095	1	2026-09-01	2027-01-20
7096	2	2026-09-01	2027-01-20
7097	1	2026-09-01	2027-01-20
7098	2	2026-09-01	2027-01-20
7099	1	2026-09-01	2027-01-20
7100	2	2026-09-01	2027-01-20
7101	1	2026-09-01	2027-01-20
7102	2	2026-09-01	2027-01-20
7103	1	2026-09-01	2027-01-20
7104	2	2026-09-01	2027-01-20
7105	1	2026-09-01	2027-01-20
7106	2	2026-09-01	2027-01-20
7107	1	2026-09-01	2027-01-20
7108	2	2026-09-01	2027-01-20
7109	1	2026-09-01	2027-01-20
7110	2	2026-09-01	2027-01-20
7111	1	2026-09-01	2027-01-20
7112	2	2026-09-01	2027-01-20
7113	1	2026-09-01	2027-01-20
7114	2	2026-09-01	2027-01-20
7115	1	2026-09-01	2027-01-20
7116	2	2026-09-01	2027-01-20
7117	1	2026-09-01	2027-01-20
7118	2	2026-09-01	2027-01-20
7119	1	2026-09-01	2027-01-20
7120	2	2026-09-01	2027-01-20
7121	1	2026-09-01	2027-01-20
7122	2	2026-09-01	2027-01-20
7123	1	2026-09-01	2027-01-20
7124	2	2026-09-01	2027-01-20
7125	1	2026-09-01	2027-01-20
7126	2	2026-09-01	2027-01-20
7127	1	2026-09-01	2027-01-20
7128	2	2026-09-01	2027-01-20
7129	1	2026-09-01	2027-01-20
7130	2	2026-09-01	2027-01-20
7131	1	2026-09-01	2027-01-20
7132	2	2026-09-01	2027-01-20
7133	1	2026-09-01	2027-01-20
7134	2	2026-09-01	2027-01-20
7135	1	2026-09-01	2027-01-20
7136	2	2026-09-01	2027-01-20
7137	1	2026-09-01	2027-01-20
7138	2	2026-09-01	2027-01-20
7139	1	2026-09-01	2027-01-20
7140	2	2026-09-01	2027-01-20
7141	1	2026-09-01	2027-01-20
7142	2	2026-09-01	2027-01-20
7143	1	2026-09-01	2027-01-20
7144	2	2026-09-01	2027-01-20
7145	1	2026-09-01	2027-01-20
7146	2	2026-09-01	2027-01-20
7147	1	2026-09-01	2027-01-20
7148	2	2026-09-01	2027-01-20
7149	1	2026-09-01	2027-01-20
7150	2	2026-09-01	2027-01-20
7151	1	2026-09-01	2027-01-20
7152	2	2026-09-01	2027-01-20
7153	1	2026-09-01	2027-01-20
7154	2	2026-09-01	2027-01-20
7155	1	2026-09-01	2027-01-20
7156	2	2026-09-01	2027-01-20
7157	1	2026-09-01	2027-01-20
7158	2	2026-09-01	2027-01-20
7159	1	2026-09-01	2027-01-20
7160	2	2026-09-01	2027-01-20
7161	1	2026-09-01	2027-01-20
7162	2	2026-09-01	2027-01-20
7163	1	2026-09-01	2027-01-20
7164	2	2026-09-01	2027-01-20
7165	1	2026-09-01	2027-01-20
7166	2	2026-09-01	2027-01-20
7167	1	2026-09-01	2027-01-20
7168	2	2026-09-01	2027-01-20
7169	1	2026-09-01	2027-01-20
7170	2	2026-09-01	2027-01-20
7171	1	2026-09-01	2027-01-20
7172	2	2026-09-01	2027-01-20
7173	1	2026-09-01	2027-01-20
7174	2	2026-09-01	2027-01-20
7175	1	2026-09-01	2027-01-20
7176	2	2026-09-01	2027-01-20
7177	1	2026-09-01	2027-01-20
7178	2	2026-09-01	2027-01-20
7179	1	2026-09-01	2027-01-20
7180	2	2026-09-01	2027-01-20
7181	1	2026-09-01	2027-01-20
7182	2	2026-09-01	2027-01-20
7183	1	2026-09-01	2027-01-20
7184	2	2026-09-01	2027-01-20
7185	1	2026-09-01	2027-01-20
7186	2	2026-09-01	2027-01-20
7187	1	2026-09-01	2027-01-20
7188	2	2026-09-01	2027-01-20
7189	1	2026-09-01	2027-01-20
7190	2	2026-09-01	2027-01-20
7191	1	2026-09-01	2027-01-20
7192	2	2026-09-01	2027-01-20
7193	1	2026-09-01	2027-01-20
7194	2	2026-09-01	2027-01-20
7195	1	2026-09-01	2027-01-20
7196	2	2026-09-01	2027-01-20
7197	1	2026-09-01	2027-01-20
7198	2	2026-09-01	2027-01-20
7199	1	2026-09-01	2027-01-20
7200	2	2026-09-01	2027-01-20
7201	1	2026-09-01	2027-01-20
7202	2	2026-09-01	2027-01-20
7203	1	2026-09-01	2027-01-20
7204	2	2026-09-01	2027-01-20
7205	1	2026-09-01	2027-01-20
7206	2	2026-09-01	2027-01-20
7207	1	2026-09-01	2027-01-20
7208	2	2026-09-01	2027-01-20
7209	1	2026-09-01	2027-01-20
7210	2	2026-09-01	2027-01-20
7211	1	2026-09-01	2027-01-20
7212	2	2026-09-01	2027-01-20
7213	1	2026-09-01	2027-01-20
7214	2	2026-09-01	2027-01-20
7215	1	2026-09-01	2027-01-20
7216	2	2026-09-01	2027-01-20
7217	1	2026-09-01	2027-01-20
7218	2	2026-09-01	2027-01-20
7219	1	2026-09-01	2027-01-20
7220	2	2026-09-01	2027-01-20
7221	1	2026-09-01	2027-01-20
7222	2	2026-09-01	2027-01-20
7223	1	2026-09-01	2027-01-20
7224	2	2026-09-01	2027-01-20
7225	1	2026-09-01	2027-01-20
7226	2	2026-09-01	2027-01-20
7227	1	2026-09-01	2027-01-20
7228	2	2026-09-01	2027-01-20
7229	1	2026-09-01	2027-01-20
7230	2	2026-09-01	2027-01-20
7231	1	2026-09-01	2027-01-20
7232	2	2026-09-01	2027-01-20
7233	1	2026-09-01	2027-01-20
7234	2	2026-09-01	2027-01-20
7235	1	2026-09-01	2027-01-20
7236	2	2026-09-01	2027-01-20
7237	1	2026-09-01	2027-01-20
7238	2	2026-09-01	2027-01-20
7239	1	2026-09-01	2027-01-20
7240	2	2026-09-01	2027-01-20
7241	1	2026-09-01	2027-01-20
7242	2	2026-09-01	2027-01-20
7243	1	2026-09-01	2027-01-20
7244	2	2026-09-01	2027-01-20
7245	1	2026-09-01	2027-01-20
7246	2	2026-09-01	2027-01-20
7247	1	2026-09-01	2027-01-20
7248	2	2026-09-01	2027-01-20
7249	1	2026-09-01	2027-01-20
7250	2	2026-09-01	2027-01-20
7251	1	2026-09-01	2027-01-20
7252	2	2026-09-01	2027-01-20
7253	1	2026-09-01	2027-01-20
7254	2	2026-09-01	2027-01-20
7255	1	2026-09-01	2027-01-20
7256	2	2026-09-01	2027-01-20
7257	1	2026-09-01	2027-01-20
7258	2	2026-09-01	2027-01-20
7259	1	2026-09-01	2027-01-20
7260	2	2026-09-01	2027-01-20
7261	1	2026-09-01	2027-01-20
7262	2	2026-09-01	2027-01-20
7263	1	2026-09-01	2027-01-20
7264	2	2026-09-01	2027-01-20
7265	1	2026-09-01	2027-01-20
7266	2	2026-09-01	2027-01-20
7267	1	2026-09-01	2027-01-20
7268	2	2026-09-01	2027-01-20
7269	1	2026-09-01	2027-01-20
7270	2	2026-09-01	2027-01-20
7271	1	2026-09-01	2027-01-20
7272	2	2026-09-01	2027-01-20
7273	1	2026-09-01	2027-01-20
7274	2	2026-09-01	2027-01-20
7275	1	2026-09-01	2027-01-20
7276	2	2026-09-01	2027-01-20
7277	1	2026-09-01	2027-01-20
7278	2	2026-09-01	2027-01-20
7279	1	2026-09-01	2027-01-20
7280	2	2026-09-01	2027-01-20
7281	1	2026-09-01	2027-01-20
7282	2	2026-09-01	2027-01-20
7283	1	2026-09-01	2027-01-20
7284	2	2026-09-01	2027-01-20
7285	1	2026-09-01	2027-01-20
7286	2	2026-09-01	2027-01-20
7287	1	2026-09-01	2027-01-20
7288	2	2026-09-01	2027-01-20
7289	1	2026-09-01	2027-01-20
7290	2	2026-09-01	2027-01-20
7291	1	2026-09-01	2027-01-20
7292	2	2026-09-01	2027-01-20
7293	1	2026-09-01	2027-01-20
7294	2	2026-09-01	2027-01-20
7295	1	2026-09-01	2027-01-20
7296	2	2026-09-01	2027-01-20
7297	1	2026-09-01	2027-01-20
7298	2	2026-09-01	2027-01-20
7299	1	2026-09-01	2027-01-20
7300	2	2026-09-01	2027-01-20
7301	1	2026-09-01	2027-01-20
7302	2	2026-09-01	2027-01-20
7303	1	2026-09-01	2027-01-20
7304	2	2026-09-01	2027-01-20
7305	1	2026-09-01	2027-01-20
7306	2	2026-09-01	2027-01-20
7307	1	2026-09-01	2027-01-20
7308	2	2026-09-01	2027-01-20
7309	1	2026-09-01	2027-01-20
7310	2	2026-09-01	2027-01-20
7311	1	2026-09-01	2027-01-20
7312	2	2026-09-01	2027-01-20
7313	1	2026-09-01	2027-01-20
7314	2	2026-09-01	2027-01-20
7315	1	2026-09-01	2027-01-20
7316	2	2026-09-01	2027-01-20
7317	1	2026-09-01	2027-01-20
7318	2	2026-09-01	2027-01-20
7319	1	2026-09-01	2027-01-20
7320	2	2026-09-01	2027-01-20
7321	1	2026-09-01	2027-01-20
7322	2	2026-09-01	2027-01-20
7323	1	2026-09-01	2027-01-20
7324	2	2026-09-01	2027-01-20
7325	1	2026-09-01	2027-01-20
7326	2	2026-09-01	2027-01-20
7327	1	2026-09-01	2027-01-20
7328	2	2026-09-01	2027-01-20
7329	1	2026-09-01	2027-01-20
7330	2	2026-09-01	2027-01-20
7331	1	2026-09-01	2027-01-20
7332	2	2026-09-01	2027-01-20
7333	1	2026-09-01	2027-01-20
7334	2	2026-09-01	2027-01-20
7335	1	2026-09-01	2027-01-20
7336	2	2026-09-01	2027-01-20
7337	1	2026-09-01	2027-01-20
7338	2	2026-09-01	2027-01-20
7339	1	2026-09-01	2027-01-20
7340	2	2026-09-01	2027-01-20
7341	1	2026-09-01	2027-01-20
7342	2	2026-09-01	2027-01-20
7343	1	2026-09-01	2027-01-20
7344	2	2026-09-01	2027-01-20
7345	1	2026-09-01	2027-01-20
7346	2	2026-09-01	2027-01-20
7347	1	2026-09-01	2027-01-20
7348	2	2026-09-01	2027-01-20
7349	1	2026-09-01	2027-01-20
7350	2	2026-09-01	2027-01-20
7351	1	2026-09-01	2027-01-20
7352	2	2026-09-01	2027-01-20
7353	1	2026-09-01	2027-01-20
7354	2	2026-09-01	2027-01-20
7355	1	2026-09-01	2027-01-20
7356	2	2026-09-01	2027-01-20
7357	1	2026-09-01	2027-01-20
7358	2	2026-09-01	2027-01-20
7359	1	2026-09-01	2027-01-20
7360	2	2026-09-01	2027-01-20
7361	1	2026-09-01	2027-01-20
7362	2	2026-09-01	2027-01-20
7363	1	2026-09-01	2027-01-20
7364	2	2026-09-01	2027-01-20
7365	1	2026-09-01	2027-01-20
7366	2	2026-09-01	2027-01-20
7367	1	2026-09-01	2027-01-20
7368	2	2026-09-01	2027-01-20
7369	1	2026-09-01	2027-01-20
7370	2	2026-09-01	2027-01-20
7371	1	2026-09-01	2027-01-20
7372	2	2026-09-01	2027-01-20
7373	1	2026-09-01	2027-01-20
7374	2	2026-09-01	2027-01-20
7375	1	2026-09-01	2027-01-20
7376	2	2026-09-01	2027-01-20
7377	1	2026-09-01	2027-01-20
7378	2	2026-09-01	2027-01-20
7379	1	2026-09-01	2027-01-20
7380	2	2026-09-01	2027-01-20
7381	1	2026-09-01	2027-01-20
7382	2	2026-09-01	2027-01-20
7383	1	2026-09-01	2027-01-20
7384	2	2026-09-01	2027-01-20
7385	1	2026-09-01	2027-01-20
7386	2	2026-09-01	2027-01-20
7387	1	2026-09-01	2027-01-20
7388	2	2026-09-01	2027-01-20
7389	1	2026-09-01	2027-01-20
7390	2	2026-09-01	2027-01-20
7391	1	2026-09-01	2027-01-20
7392	2	2026-09-01	2027-01-20
7393	1	2026-09-01	2027-01-20
7394	2	2026-09-01	2027-01-20
7395	1	2026-09-01	2027-01-20
7396	2	2026-09-01	2027-01-20
7397	1	2026-09-01	2027-01-20
7398	2	2026-09-01	2027-01-20
7399	1	2026-09-01	2027-01-20
7400	2	2026-09-01	2027-01-20
7401	1	2026-09-01	2027-01-20
7402	2	2026-09-01	2027-01-20
7403	1	2026-09-01	2027-01-20
7404	2	2026-09-01	2027-01-20
7405	1	2026-09-01	2027-01-20
7406	2	2026-09-01	2027-01-20
7407	1	2026-09-01	2027-01-20
7408	2	2026-09-01	2027-01-20
7409	1	2026-09-01	2027-01-20
7410	2	2026-09-01	2027-01-20
7411	1	2026-09-01	2027-01-20
7412	2	2026-09-01	2027-01-20
7413	1	2026-09-01	2027-01-20
7414	2	2026-09-01	2027-01-20
7415	1	2026-09-01	2027-01-20
7416	2	2026-09-01	2027-01-20
7417	1	2026-09-01	2027-01-20
7418	2	2026-09-01	2027-01-20
7419	1	2026-09-01	2027-01-20
7420	2	2026-09-01	2027-01-20
7421	1	2026-09-01	2027-01-20
7422	2	2026-09-01	2027-01-20
7423	1	2026-09-01	2027-01-20
7424	2	2026-09-01	2027-01-20
7425	1	2026-09-01	2027-01-20
7426	2	2026-09-01	2027-01-20
7427	1	2026-09-01	2027-01-20
7428	2	2026-09-01	2027-01-20
7429	1	2026-09-01	2027-01-20
7430	2	2026-09-01	2027-01-20
7431	1	2026-09-01	2027-01-20
7432	2	2026-09-01	2027-01-20
7433	1	2026-09-01	2027-01-20
7434	2	2026-09-01	2027-01-20
7435	1	2026-09-01	2027-01-20
7436	2	2026-09-01	2027-01-20
7437	1	2026-09-01	2027-01-20
7438	2	2026-09-01	2027-01-20
7439	1	2026-09-01	2027-01-20
7440	2	2026-09-01	2027-01-20
7441	1	2026-09-01	2027-01-20
7442	2	2026-09-01	2027-01-20
7443	1	2026-09-01	2027-01-20
7444	2	2026-09-01	2027-01-20
7445	1	2026-09-01	2027-01-20
7446	2	2026-09-01	2027-01-20
7447	1	2026-09-01	2027-01-20
7448	2	2026-09-01	2027-01-20
7449	1	2026-09-01	2027-01-20
7450	2	2026-09-01	2027-01-20
7451	1	2026-09-01	2027-01-20
7452	2	2026-09-01	2027-01-20
7453	1	2026-09-01	2027-01-20
7454	2	2026-09-01	2027-01-20
7455	1	2026-09-01	2027-01-20
7456	2	2026-09-01	2027-01-20
7457	1	2026-09-01	2027-01-20
7458	2	2026-09-01	2027-01-20
7459	1	2026-09-01	2027-01-20
7460	2	2026-09-01	2027-01-20
7461	1	2026-09-01	2027-01-20
7462	2	2026-09-01	2027-01-20
7463	1	2026-09-01	2027-01-20
7464	2	2026-09-01	2027-01-20
7465	1	2026-09-01	2027-01-20
7466	2	2026-09-01	2027-01-20
7467	1	2026-09-01	2027-01-20
7468	2	2026-09-01	2027-01-20
7469	1	2026-09-01	2027-01-20
7470	2	2026-09-01	2027-01-20
7471	1	2026-09-01	2027-01-20
7472	2	2026-09-01	2027-01-20
7473	1	2026-09-01	2027-01-20
7474	2	2026-09-01	2027-01-20
7475	1	2026-09-01	2027-01-20
7476	2	2026-09-01	2027-01-20
7477	1	2026-09-01	2027-01-20
7478	2	2026-09-01	2027-01-20
7479	1	2026-09-01	2027-01-20
7480	2	2026-09-01	2027-01-20
7481	1	2026-09-01	2027-01-20
7482	2	2026-09-01	2027-01-20
7483	1	2026-09-01	2027-01-20
7484	2	2026-09-01	2027-01-20
7485	1	2026-09-01	2027-01-20
7486	2	2026-09-01	2027-01-20
7487	1	2026-09-01	2027-01-20
7488	2	2026-09-01	2027-01-20
7489	1	2026-09-01	2027-01-20
7490	2	2026-09-01	2027-01-20
7491	1	2026-09-01	2027-01-20
7492	2	2026-09-01	2027-01-20
7493	1	2026-09-01	2027-01-20
7494	2	2026-09-01	2027-01-20
7495	1	2026-09-01	2027-01-20
7496	2	2026-09-01	2027-01-20
7497	1	2026-09-01	2027-01-20
7498	2	2026-09-01	2027-01-20
7499	1	2026-09-01	2027-01-20
7500	2	2026-09-01	2027-01-20
7501	1	2026-09-01	2027-01-20
7502	2	2026-09-01	2027-01-20
7503	1	2026-09-01	2027-01-20
7504	2	2026-09-01	2027-01-20
7505	1	2026-09-01	2027-01-20
7506	2	2026-09-01	2027-01-20
7507	1	2026-09-01	2027-01-20
7508	2	2026-09-01	2027-01-20
7509	1	2026-09-01	2027-01-20
7510	2	2026-09-01	2027-01-20
7511	1	2026-09-01	2027-01-20
7512	2	2026-09-01	2027-01-20
7513	1	2026-09-01	2027-01-20
7514	2	2026-09-01	2027-01-20
7515	1	2026-09-01	2027-01-20
7516	2	2026-09-01	2027-01-20
7517	1	2026-09-01	2027-01-20
7518	2	2026-09-01	2027-01-20
7519	1	2026-09-01	2027-01-20
7520	2	2026-09-01	2027-01-20
7521	1	2026-09-01	2027-01-20
7522	2	2026-09-01	2027-01-20
7523	1	2026-09-01	2027-01-20
7524	2	2026-09-01	2027-01-20
7525	1	2026-09-01	2027-01-20
7526	2	2026-09-01	2027-01-20
7527	1	2026-09-01	2027-01-20
7528	2	2026-09-01	2027-01-20
7529	1	2026-09-01	2027-01-20
7530	2	2026-09-01	2027-01-20
7531	1	2026-09-01	2027-01-20
7532	2	2026-09-01	2027-01-20
7533	1	2026-09-01	2027-01-20
7534	2	2026-09-01	2027-01-20
7535	1	2026-09-01	2027-01-20
7536	2	2026-09-01	2027-01-20
7537	1	2026-09-01	2027-01-20
7538	2	2026-09-01	2027-01-20
7539	1	2026-09-01	2027-01-20
7540	2	2026-09-01	2027-01-20
7541	1	2026-09-01	2027-01-20
7542	2	2026-09-01	2027-01-20
7543	1	2026-09-01	2027-01-20
7544	2	2026-09-01	2027-01-20
7545	1	2026-09-01	2027-01-20
7546	2	2026-09-01	2027-01-20
7547	1	2026-09-01	2027-01-20
7548	2	2026-09-01	2027-01-20
7549	1	2026-09-01	2027-01-20
7550	2	2026-09-01	2027-01-20
7551	1	2026-09-01	2027-01-20
7552	2	2026-09-01	2027-01-20
7553	1	2026-09-01	2027-01-20
7554	2	2026-09-01	2027-01-20
7555	1	2026-09-01	2027-01-20
7556	2	2026-09-01	2027-01-20
7557	1	2026-09-01	2027-01-20
7558	2	2026-09-01	2027-01-20
7559	1	2026-09-01	2027-01-20
7560	2	2026-09-01	2027-01-20
7561	1	2026-09-01	2027-01-20
7562	2	2026-09-01	2027-01-20
7563	1	2026-09-01	2027-01-20
7564	2	2026-09-01	2027-01-20
7565	1	2026-09-01	2027-01-20
7566	2	2026-09-01	2027-01-20
7567	1	2026-09-01	2027-01-20
7568	2	2026-09-01	2027-01-20
7569	1	2026-09-01	2027-01-20
7570	2	2026-09-01	2027-01-20
7571	1	2026-09-01	2027-01-20
7572	2	2026-09-01	2027-01-20
7573	1	2026-09-01	2027-01-20
7574	2	2026-09-01	2027-01-20
7575	1	2026-09-01	2027-01-20
7576	2	2026-09-01	2027-01-20
7577	1	2026-09-01	2027-01-20
7578	2	2026-09-01	2027-01-20
7579	1	2026-09-01	2027-01-20
7580	2	2026-09-01	2027-01-20
7581	1	2026-09-01	2027-01-20
7582	2	2026-09-01	2027-01-20
7583	1	2026-09-01	2027-01-20
7584	2	2026-09-01	2027-01-20
7585	1	2026-09-01	2027-01-20
7586	2	2026-09-01	2027-01-20
7587	1	2026-09-01	2027-01-20
7588	2	2026-09-01	2027-01-20
7589	1	2026-09-01	2027-01-20
7590	2	2026-09-01	2027-01-20
7591	1	2026-09-01	2027-01-20
7592	2	2026-09-01	2027-01-20
7593	1	2026-09-01	2027-01-20
7594	2	2026-09-01	2027-01-20
7595	1	2026-09-01	2027-01-20
7596	2	2026-09-01	2027-01-20
7597	1	2026-09-01	2027-01-20
7598	2	2026-09-01	2027-01-20
7599	1	2026-09-01	2027-01-20
7600	2	2026-09-01	2027-01-20
7601	1	2026-09-01	2027-01-20
7602	2	2026-09-01	2027-01-20
7603	1	2026-09-01	2027-01-20
7604	2	2026-09-01	2027-01-20
7605	1	2026-09-01	2027-01-20
7606	2	2026-09-01	2027-01-20
7607	1	2026-09-01	2027-01-20
7608	2	2026-09-01	2027-01-20
7609	1	2026-09-01	2027-01-20
7610	2	2026-09-01	2027-01-20
7611	1	2026-09-01	2027-01-20
7612	2	2026-09-01	2027-01-20
7613	1	2026-09-01	2027-01-20
7614	2	2026-09-01	2027-01-20
7615	1	2026-09-01	2027-01-20
7616	2	2026-09-01	2027-01-20
7617	1	2026-09-01	2027-01-20
7618	2	2026-09-01	2027-01-20
7619	1	2026-09-01	2027-01-20
7620	2	2026-09-01	2027-01-20
7621	1	2026-09-01	2027-01-20
7622	2	2026-09-01	2027-01-20
7623	1	2026-09-01	2027-01-20
7624	2	2026-09-01	2027-01-20
7625	1	2026-09-01	2027-01-20
7626	2	2026-09-01	2027-01-20
7627	1	2026-09-01	2027-01-20
7628	2	2026-09-01	2027-01-20
7629	1	2026-09-01	2027-01-20
7630	2	2026-09-01	2027-01-20
7631	1	2026-09-01	2027-01-20
7632	2	2026-09-01	2027-01-20
7633	1	2026-09-01	2027-01-20
7634	2	2026-09-01	2027-01-20
7635	1	2026-09-01	2027-01-20
7636	2	2026-09-01	2027-01-20
7637	1	2026-09-01	2027-01-20
7638	2	2026-09-01	2027-01-20
7639	1	2026-09-01	2027-01-20
7640	2	2026-09-01	2027-01-20
7641	1	2026-09-01	2027-01-20
7642	2	2026-09-01	2027-01-20
7643	1	2026-09-01	2027-01-20
7644	2	2026-09-01	2027-01-20
7645	1	2026-09-01	2027-01-20
7646	2	2026-09-01	2027-01-20
7647	1	2026-09-01	2027-01-20
7648	2	2026-09-01	2027-01-20
7649	1	2026-09-01	2027-01-20
7650	2	2026-09-01	2027-01-20
7651	1	2026-09-01	2027-01-20
7652	2	2026-09-01	2027-01-20
7653	1	2026-09-01	2027-01-20
7654	2	2026-09-01	2027-01-20
7655	1	2026-09-01	2027-01-20
7656	2	2026-09-01	2027-01-20
7657	1	2026-09-01	2027-01-20
7658	2	2026-09-01	2027-01-20
7659	1	2026-09-01	2027-01-20
7660	2	2026-09-01	2027-01-20
7661	1	2026-09-01	2027-01-20
7662	2	2026-09-01	2027-01-20
7663	1	2026-09-01	2027-01-20
7664	2	2026-09-01	2027-01-20
7665	1	2026-09-01	2027-01-20
7666	2	2026-09-01	2027-01-20
7667	1	2026-09-01	2027-01-20
7668	2	2026-09-01	2027-01-20
7669	1	2026-09-01	2027-01-20
7670	2	2026-09-01	2027-01-20
7671	1	2026-09-01	2027-01-20
7672	2	2026-09-01	2027-01-20
7673	1	2026-09-01	2027-01-20
7674	2	2026-09-01	2027-01-20
7675	1	2026-09-01	2027-01-20
7676	2	2026-09-01	2027-01-20
7677	1	2026-09-01	2027-01-20
7678	2	2026-09-01	2027-01-20
7679	1	2026-09-01	2027-01-20
7680	2	2026-09-01	2027-01-20
7681	1	2026-09-01	2027-01-20
7682	2	2026-09-01	2027-01-20
7683	1	2026-09-01	2027-01-20
7684	2	2026-09-01	2027-01-20
7685	1	2026-09-01	2027-01-20
7686	2	2026-09-01	2027-01-20
7687	1	2026-09-01	2027-01-20
7688	2	2026-09-01	2027-01-20
7689	1	2026-09-01	2027-01-20
7690	2	2026-09-01	2027-01-20
7691	1	2026-09-01	2027-01-20
7692	2	2026-09-01	2027-01-20
7693	1	2026-09-01	2027-01-20
7694	2	2026-09-01	2027-01-20
7695	1	2026-09-01	2027-01-20
7696	2	2026-09-01	2027-01-20
7697	1	2026-09-01	2027-01-20
7698	2	2026-09-01	2027-01-20
7699	1	2026-09-01	2027-01-20
7700	2	2026-09-01	2027-01-20
7701	1	2026-09-01	2027-01-20
7702	2	2026-09-01	2027-01-20
7703	1	2026-09-01	2027-01-20
7704	2	2026-09-01	2027-01-20
7705	1	2026-09-01	2027-01-20
7706	2	2026-09-01	2027-01-20
7707	1	2026-09-01	2027-01-20
7708	2	2026-09-01	2027-01-20
7709	1	2026-09-01	2027-01-20
7710	2	2026-09-01	2027-01-20
7711	1	2026-09-01	2027-01-20
7712	2	2026-09-01	2027-01-20
7713	1	2026-09-01	2027-01-20
7714	2	2026-09-01	2027-01-20
7715	1	2026-09-01	2027-01-20
7716	2	2026-09-01	2027-01-20
7717	1	2026-09-01	2027-01-20
7718	2	2026-09-01	2027-01-20
7719	1	2026-09-01	2027-01-20
7720	2	2026-09-01	2027-01-20
7721	1	2026-09-01	2027-01-20
7722	2	2026-09-01	2027-01-20
7723	1	2026-09-01	2027-01-20
7724	2	2026-09-01	2027-01-20
7725	1	2026-09-01	2027-01-20
7726	2	2026-09-01	2027-01-20
7727	1	2026-09-01	2027-01-20
7728	2	2026-09-01	2027-01-20
7729	1	2026-09-01	2027-01-20
7730	2	2026-09-01	2027-01-20
7731	1	2026-09-01	2027-01-20
7732	2	2026-09-01	2027-01-20
7733	1	2026-09-01	2027-01-20
7734	2	2026-09-01	2027-01-20
7735	1	2026-09-01	2027-01-20
7736	2	2026-09-01	2027-01-20
7737	1	2026-09-01	2027-01-20
7738	2	2026-09-01	2027-01-20
7739	1	2026-09-01	2027-01-20
7740	2	2026-09-01	2027-01-20
7741	1	2026-09-01	2027-01-20
7742	2	2026-09-01	2027-01-20
7743	1	2026-09-01	2027-01-20
7744	2	2026-09-01	2027-01-20
7745	1	2026-09-01	2027-01-20
7746	2	2026-09-01	2027-01-20
7747	1	2026-09-01	2027-01-20
7748	2	2026-09-01	2027-01-20
7749	1	2026-09-01	2027-01-20
7750	2	2026-09-01	2027-01-20
7751	1	2026-09-01	2027-01-20
7752	2	2026-09-01	2027-01-20
7753	1	2026-09-01	2027-01-20
7754	2	2026-09-01	2027-01-20
7755	1	2026-09-01	2027-01-20
7756	2	2026-09-01	2027-01-20
7757	1	2026-09-01	2027-01-20
7758	2	2026-09-01	2027-01-20
7759	1	2026-09-01	2027-01-20
7760	2	2026-09-01	2027-01-20
7761	1	2026-09-01	2027-01-20
7762	2	2026-09-01	2027-01-20
7763	1	2026-09-01	2027-01-20
7764	2	2026-09-01	2027-01-20
7765	1	2026-09-01	2027-01-20
7766	2	2026-09-01	2027-01-20
7767	1	2026-09-01	2027-01-20
7768	2	2026-09-01	2027-01-20
7769	1	2026-09-01	2027-01-20
7770	2	2026-09-01	2027-01-20
7771	1	2026-09-01	2027-01-20
7772	2	2026-09-01	2027-01-20
7773	1	2026-09-01	2027-01-20
7774	2	2026-09-01	2027-01-20
7775	1	2026-09-01	2027-01-20
7776	2	2026-09-01	2027-01-20
7777	1	2026-09-01	2027-01-20
7778	2	2026-09-01	2027-01-20
7779	1	2026-09-01	2027-01-20
7780	2	2026-09-01	2027-01-20
7781	1	2026-09-01	2027-01-20
7782	2	2026-09-01	2027-01-20
7783	1	2026-09-01	2027-01-20
7784	2	2026-09-01	2027-01-20
7785	1	2026-09-01	2027-01-20
7786	2	2026-09-01	2027-01-20
7787	1	2026-09-01	2027-01-20
7788	2	2026-09-01	2027-01-20
7789	1	2026-09-01	2027-01-20
7790	2	2026-09-01	2027-01-20
7791	1	2026-09-01	2027-01-20
7792	2	2026-09-01	2027-01-20
7793	1	2026-09-01	2027-01-20
7794	2	2026-09-01	2027-01-20
7795	1	2026-09-01	2027-01-20
7796	2	2026-09-01	2027-01-20
7797	1	2026-09-01	2027-01-20
7798	2	2026-09-01	2027-01-20
7799	1	2026-09-01	2027-01-20
7800	2	2026-09-01	2027-01-20
7801	1	2026-09-01	2027-01-20
7802	2	2026-09-01	2027-01-20
7803	1	2026-09-01	2027-01-20
7804	2	2026-09-01	2027-01-20
7805	1	2026-09-01	2027-01-20
7806	2	2026-09-01	2027-01-20
7807	1	2026-09-01	2027-01-20
7808	2	2026-09-01	2027-01-20
7809	1	2026-09-01	2027-01-20
7810	2	2026-09-01	2027-01-20
7811	1	2026-09-01	2027-01-20
7812	2	2026-09-01	2027-01-20
7813	1	2026-09-01	2027-01-20
7814	2	2026-09-01	2027-01-20
7815	1	2026-09-01	2027-01-20
7816	2	2026-09-01	2027-01-20
7817	1	2026-09-01	2027-01-20
7818	2	2026-09-01	2027-01-20
7819	1	2026-09-01	2027-01-20
7820	2	2026-09-01	2027-01-20
7821	1	2026-09-01	2027-01-20
7822	2	2026-09-01	2027-01-20
7823	1	2026-09-01	2027-01-20
7824	2	2026-09-01	2027-01-20
7825	1	2026-09-01	2027-01-20
7826	2	2026-09-01	2027-01-20
7827	1	2026-09-01	2027-01-20
7828	2	2026-09-01	2027-01-20
7829	1	2026-09-01	2027-01-20
7830	2	2026-09-01	2027-01-20
7831	1	2026-09-01	2027-01-20
7832	2	2026-09-01	2027-01-20
7833	1	2026-09-01	2027-01-20
7834	2	2026-09-01	2027-01-20
7835	1	2026-09-01	2027-01-20
7836	2	2026-09-01	2027-01-20
7837	1	2026-09-01	2027-01-20
7838	2	2026-09-01	2027-01-20
7839	1	2026-09-01	2027-01-20
7840	2	2026-09-01	2027-01-20
7841	1	2026-09-01	2027-01-20
7842	2	2026-09-01	2027-01-20
7843	1	2026-09-01	2027-01-20
7844	2	2026-09-01	2027-01-20
7845	1	2026-09-01	2027-01-20
7846	2	2026-09-01	2027-01-20
7847	1	2026-09-01	2027-01-20
7848	2	2026-09-01	2027-01-20
7849	1	2026-09-01	2027-01-20
7850	2	2026-09-01	2027-01-20
7851	1	2026-09-01	2027-01-20
7852	2	2026-09-01	2027-01-20
7853	1	2026-09-01	2027-01-20
7854	2	2026-09-01	2027-01-20
7855	1	2026-09-01	2027-01-20
7856	2	2026-09-01	2027-01-20
7857	1	2026-09-01	2027-01-20
7858	2	2026-09-01	2027-01-20
7859	1	2026-09-01	2027-01-20
7860	2	2026-09-01	2027-01-20
7861	1	2026-09-01	2027-01-20
7862	2	2026-09-01	2027-01-20
7863	1	2026-09-01	2027-01-20
7864	2	2026-09-01	2027-01-20
7865	1	2026-09-01	2027-01-20
7866	2	2026-09-01	2027-01-20
7867	1	2026-09-01	2027-01-20
7868	2	2026-09-01	2027-01-20
7869	1	2026-09-01	2027-01-20
7870	2	2026-09-01	2027-01-20
7871	1	2026-09-01	2027-01-20
7872	2	2026-09-01	2027-01-20
7873	1	2026-09-01	2027-01-20
7874	2	2026-09-01	2027-01-20
7875	1	2026-09-01	2027-01-20
7876	2	2026-09-01	2027-01-20
7877	1	2026-09-01	2027-01-20
7878	2	2026-09-01	2027-01-20
7879	1	2026-09-01	2027-01-20
7880	2	2026-09-01	2027-01-20
7881	1	2026-09-01	2027-01-20
7882	2	2026-09-01	2027-01-20
7883	1	2026-09-01	2027-01-20
7884	2	2026-09-01	2027-01-20
7885	1	2026-09-01	2027-01-20
7886	2	2026-09-01	2027-01-20
7887	1	2026-09-01	2027-01-20
7888	2	2026-09-01	2027-01-20
7889	1	2026-09-01	2027-01-20
7890	2	2026-09-01	2027-01-20
7891	1	2026-09-01	2027-01-20
7892	2	2026-09-01	2027-01-20
7893	1	2026-09-01	2027-01-20
7894	2	2026-09-01	2027-01-20
7895	1	2026-09-01	2027-01-20
7896	2	2026-09-01	2027-01-20
7897	1	2026-09-01	2027-01-20
7898	2	2026-09-01	2027-01-20
7899	1	2026-09-01	2027-01-20
7900	2	2026-09-01	2027-01-20
7901	1	2026-09-01	2027-01-20
7902	2	2026-09-01	2027-01-20
7903	1	2026-09-01	2027-01-20
7904	2	2026-09-01	2027-01-20
7905	1	2026-09-01	2027-01-20
7906	2	2026-09-01	2027-01-20
7907	1	2026-09-01	2027-01-20
7908	2	2026-09-01	2027-01-20
7909	1	2026-09-01	2027-01-20
7910	2	2026-09-01	2027-01-20
7911	1	2026-09-01	2027-01-20
7912	2	2026-09-01	2027-01-20
7913	1	2026-09-01	2027-01-20
7914	2	2026-09-01	2027-01-20
7915	1	2026-09-01	2027-01-20
7916	2	2026-09-01	2027-01-20
7917	1	2026-09-01	2027-01-20
7918	2	2026-09-01	2027-01-20
7919	1	2026-09-01	2027-01-20
7920	2	2026-09-01	2027-01-20
7921	1	2026-09-01	2027-01-20
7922	2	2026-09-01	2027-01-20
7923	1	2026-09-01	2027-01-20
7924	2	2026-09-01	2027-01-20
7925	1	2026-09-01	2027-01-20
7926	2	2026-09-01	2027-01-20
7927	1	2026-09-01	2027-01-20
7928	2	2026-09-01	2027-01-20
7929	1	2026-09-01	2027-01-20
7930	2	2026-09-01	2027-01-20
7931	1	2026-09-01	2027-01-20
7932	2	2026-09-01	2027-01-20
7933	1	2026-09-01	2027-01-20
7934	2	2026-09-01	2027-01-20
7935	1	2026-09-01	2027-01-20
7936	2	2026-09-01	2027-01-20
7937	1	2026-09-01	2027-01-20
7938	2	2026-09-01	2027-01-20
7939	1	2026-09-01	2027-01-20
7940	2	2026-09-01	2027-01-20
7941	1	2026-09-01	2027-01-20
7942	2	2026-09-01	2027-01-20
7943	1	2026-09-01	2027-01-20
7944	2	2026-09-01	2027-01-20
7945	1	2026-09-01	2027-01-20
7946	2	2026-09-01	2027-01-20
7947	1	2026-09-01	2027-01-20
7948	2	2026-09-01	2027-01-20
7949	1	2026-09-01	2027-01-20
7950	2	2026-09-01	2027-01-20
7951	1	2026-09-01	2027-01-20
7952	2	2026-09-01	2027-01-20
7953	1	2026-09-01	2027-01-20
7954	2	2026-09-01	2027-01-20
7955	1	2026-09-01	2027-01-20
7956	2	2026-09-01	2027-01-20
7957	1	2026-09-01	2027-01-20
7958	2	2026-09-01	2027-01-20
7959	1	2026-09-01	2027-01-20
7960	2	2026-09-01	2027-01-20
7961	1	2026-09-01	2027-01-20
7962	2	2026-09-01	2027-01-20
7963	1	2026-09-01	2027-01-20
7964	2	2026-09-01	2027-01-20
7965	1	2026-09-01	2027-01-20
7966	2	2026-09-01	2027-01-20
7967	1	2026-09-01	2027-01-20
7968	2	2026-09-01	2027-01-20
7969	1	2026-09-01	2027-01-20
7970	2	2026-09-01	2027-01-20
7971	1	2026-09-01	2027-01-20
7972	2	2026-09-01	2027-01-20
7973	1	2026-09-01	2027-01-20
7974	2	2026-09-01	2027-01-20
7975	1	2026-09-01	2027-01-20
7976	2	2026-09-01	2027-01-20
7977	1	2026-09-01	2027-01-20
7978	2	2026-09-01	2027-01-20
7979	1	2026-09-01	2027-01-20
7980	2	2026-09-01	2027-01-20
7981	1	2026-09-01	2027-01-20
7982	2	2026-09-01	2027-01-20
7983	1	2026-09-01	2027-01-20
7984	2	2026-09-01	2027-01-20
7985	1	2026-09-01	2027-01-20
7986	2	2026-09-01	2027-01-20
7987	1	2026-09-01	2027-01-20
7988	2	2026-09-01	2027-01-20
7989	1	2026-09-01	2027-01-20
7990	2	2026-09-01	2027-01-20
7991	1	2026-09-01	2027-01-20
7992	2	2026-09-01	2027-01-20
7993	1	2026-09-01	2027-01-20
7994	2	2026-09-01	2027-01-20
7995	1	2026-09-01	2027-01-20
7996	2	2026-09-01	2027-01-20
7997	1	2026-09-01	2027-01-20
7998	2	2026-09-01	2027-01-20
7999	1	2026-09-01	2027-01-20
8000	2	2026-09-01	2027-01-20
8001	1	2026-09-01	2027-01-20
8002	2	2026-09-01	2027-01-20
8003	1	2026-09-01	2027-01-20
8004	2	2026-09-01	2027-01-20
8005	1	2026-09-01	2027-01-20
8006	2	2026-09-01	2027-01-20
8007	1	2026-09-01	2027-01-20
8008	2	2026-09-01	2027-01-20
8009	1	2026-09-01	2027-01-20
8010	2	2026-09-01	2027-01-20
8011	1	2026-09-01	2027-01-20
8012	2	2026-09-01	2027-01-20
8013	1	2026-09-01	2027-01-20
8014	2	2026-09-01	2027-01-20
8015	1	2026-09-01	2027-01-20
8016	2	2026-09-01	2027-01-20
8017	1	2026-09-01	2027-01-20
8018	2	2026-09-01	2027-01-20
8019	1	2026-09-01	2027-01-20
8020	2	2026-09-01	2027-01-20
8021	1	2026-09-01	2027-01-20
8022	2	2026-09-01	2027-01-20
8023	1	2026-09-01	2027-01-20
8024	2	2026-09-01	2027-01-20
8025	1	2026-09-01	2027-01-20
8026	2	2026-09-01	2027-01-20
8027	1	2026-09-01	2027-01-20
8028	2	2026-09-01	2027-01-20
8029	1	2026-09-01	2027-01-20
8030	2	2026-09-01	2027-01-20
8031	1	2026-09-01	2027-01-20
8032	2	2026-09-01	2027-01-20
8033	1	2026-09-01	2027-01-20
8034	2	2026-09-01	2027-01-20
8035	1	2026-09-01	2027-01-20
8036	2	2026-09-01	2027-01-20
8037	1	2026-09-01	2027-01-20
8038	2	2026-09-01	2027-01-20
8039	1	2026-09-01	2027-01-20
8040	2	2026-09-01	2027-01-20
8041	1	2026-09-01	2027-01-20
8042	2	2026-09-01	2027-01-20
8043	1	2026-09-01	2027-01-20
8044	2	2026-09-01	2027-01-20
8045	1	2026-09-01	2027-01-20
8046	2	2026-09-01	2027-01-20
8047	1	2026-09-01	2027-01-20
8048	2	2026-09-01	2027-01-20
8049	1	2026-09-01	2027-01-20
8050	2	2026-09-01	2027-01-20
8051	1	2026-09-01	2027-01-20
8052	2	2026-09-01	2027-01-20
8053	1	2026-09-01	2027-01-20
8054	2	2026-09-01	2027-01-20
8055	1	2026-09-01	2027-01-20
8056	2	2026-09-01	2027-01-20
8057	1	2026-09-01	2027-01-20
8058	2	2026-09-01	2027-01-20
8059	1	2026-09-01	2027-01-20
8060	2	2026-09-01	2027-01-20
8061	1	2026-09-01	2027-01-20
8062	2	2026-09-01	2027-01-20
8063	1	2026-09-01	2027-01-20
8064	2	2026-09-01	2027-01-20
8065	1	2026-09-01	2027-01-20
8066	2	2026-09-01	2027-01-20
8067	1	2026-09-01	2027-01-20
8068	2	2026-09-01	2027-01-20
8069	1	2026-09-01	2027-01-20
8070	2	2026-09-01	2027-01-20
8071	1	2026-09-01	2027-01-20
8072	2	2026-09-01	2027-01-20
8073	1	2026-09-01	2027-01-20
8074	2	2026-09-01	2027-01-20
8075	1	2026-09-01	2027-01-20
8076	2	2026-09-01	2027-01-20
8077	1	2026-09-01	2027-01-20
8078	2	2026-09-01	2027-01-20
8079	1	2026-09-01	2027-01-20
8080	2	2026-09-01	2027-01-20
8081	1	2026-09-01	2027-01-20
8082	2	2026-09-01	2027-01-20
8083	1	2026-09-01	2027-01-20
8084	2	2026-09-01	2027-01-20
8085	1	2026-09-01	2027-01-20
8086	2	2026-09-01	2027-01-20
8087	1	2026-09-01	2027-01-20
8088	2	2026-09-01	2027-01-20
8089	1	2026-09-01	2027-01-20
8090	2	2026-09-01	2027-01-20
8091	1	2026-09-01	2027-01-20
8092	2	2026-09-01	2027-01-20
8093	1	2026-09-01	2027-01-20
8094	2	2026-09-01	2027-01-20
8095	1	2026-09-01	2027-01-20
8096	2	2026-09-01	2027-01-20
8097	1	2026-09-01	2027-01-20
8098	2	2026-09-01	2027-01-20
8099	1	2026-09-01	2027-01-20
8100	2	2026-09-01	2027-01-20
8101	1	2026-09-01	2027-01-20
8102	2	2026-09-01	2027-01-20
8103	1	2026-09-01	2027-01-20
8104	2	2026-09-01	2027-01-20
8105	1	2026-09-01	2027-01-20
8106	2	2026-09-01	2027-01-20
8107	1	2026-09-01	2027-01-20
8108	2	2026-09-01	2027-01-20
8109	1	2026-09-01	2027-01-20
8110	2	2026-09-01	2027-01-20
8111	1	2026-09-01	2027-01-20
8112	2	2026-09-01	2027-01-20
8113	1	2026-09-01	2027-01-20
8114	2	2026-09-01	2027-01-20
8115	1	2026-09-01	2027-01-20
8116	2	2026-09-01	2027-01-20
8117	1	2026-09-01	2027-01-20
8118	2	2026-09-01	2027-01-20
8119	1	2026-09-01	2027-01-20
8120	2	2026-09-01	2027-01-20
8121	1	2026-09-01	2027-01-20
8122	2	2026-09-01	2027-01-20
8123	1	2026-09-01	2027-01-20
8124	2	2026-09-01	2027-01-20
8125	1	2026-09-01	2027-01-20
8126	2	2026-09-01	2027-01-20
8127	1	2026-09-01	2027-01-20
8128	2	2026-09-01	2027-01-20
8129	1	2026-09-01	2027-01-20
8130	2	2026-09-01	2027-01-20
8131	1	2026-09-01	2027-01-20
8132	2	2026-09-01	2027-01-20
8133	1	2026-09-01	2027-01-20
8134	2	2026-09-01	2027-01-20
8135	1	2026-09-01	2027-01-20
8136	2	2026-09-01	2027-01-20
8137	1	2026-09-01	2027-01-20
8138	2	2026-09-01	2027-01-20
8139	1	2026-09-01	2027-01-20
8140	2	2026-09-01	2027-01-20
8141	1	2026-09-01	2027-01-20
8142	2	2026-09-01	2027-01-20
8143	1	2026-09-01	2027-01-20
8144	2	2026-09-01	2027-01-20
8145	1	2026-09-01	2027-01-20
8146	2	2026-09-01	2027-01-20
8147	1	2026-09-01	2027-01-20
8148	2	2026-09-01	2027-01-20
8149	1	2026-09-01	2027-01-20
8150	2	2026-09-01	2027-01-20
8151	1	2026-09-01	2027-01-20
8152	2	2026-09-01	2027-01-20
8153	1	2026-09-01	2027-01-20
8154	2	2026-09-01	2027-01-20
8155	1	2026-09-01	2027-01-20
8156	2	2026-09-01	2027-01-20
8157	1	2026-09-01	2027-01-20
8158	2	2026-09-01	2027-01-20
8159	1	2026-09-01	2027-01-20
8160	2	2026-09-01	2027-01-20
8161	1	2026-09-01	2027-01-20
8162	2	2026-09-01	2027-01-20
8163	1	2026-09-01	2027-01-20
8164	2	2026-09-01	2027-01-20
8165	1	2026-09-01	2027-01-20
8166	2	2026-09-01	2027-01-20
8167	1	2026-09-01	2027-01-20
8168	2	2026-09-01	2027-01-20
8169	1	2026-09-01	2027-01-20
8170	2	2026-09-01	2027-01-20
8171	1	2026-09-01	2027-01-20
8172	2	2026-09-01	2027-01-20
8173	1	2026-09-01	2027-01-20
8174	2	2026-09-01	2027-01-20
8175	1	2026-09-01	2027-01-20
8176	2	2026-09-01	2027-01-20
8177	1	2026-09-01	2027-01-20
8178	2	2026-09-01	2027-01-20
8179	1	2026-09-01	2027-01-20
8180	2	2026-09-01	2027-01-20
8181	1	2026-09-01	2027-01-20
8182	2	2026-09-01	2027-01-20
8183	1	2026-09-01	2027-01-20
8184	2	2026-09-01	2027-01-20
8185	1	2026-09-01	2027-01-20
8186	2	2026-09-01	2027-01-20
8187	1	2026-09-01	2027-01-20
8188	2	2026-09-01	2027-01-20
8189	1	2026-09-01	2027-01-20
8190	2	2026-09-01	2027-01-20
8191	1	2026-09-01	2027-01-20
8192	2	2026-09-01	2027-01-20
8193	1	2026-09-01	2027-01-20
8194	2	2026-09-01	2027-01-20
8195	1	2026-09-01	2027-01-20
8196	2	2026-09-01	2027-01-20
8197	1	2026-09-01	2027-01-20
8198	2	2026-09-01	2027-01-20
8199	1	2026-09-01	2027-01-20
8200	2	2026-09-01	2027-01-20
8201	1	2026-09-01	2027-01-20
8202	2	2026-09-01	2027-01-20
8203	1	2026-09-01	2027-01-20
8204	2	2026-09-01	2027-01-20
8205	1	2026-09-01	2027-01-20
8206	2	2026-09-01	2027-01-20
8207	1	2026-09-01	2027-01-20
8208	2	2026-09-01	2027-01-20
8209	1	2026-09-01	2027-01-20
8210	2	2026-09-01	2027-01-20
8211	1	2026-09-01	2027-01-20
8212	2	2026-09-01	2027-01-20
8213	1	2026-09-01	2027-01-20
8214	2	2026-09-01	2027-01-20
8215	1	2026-09-01	2027-01-20
8216	2	2026-09-01	2027-01-20
8217	1	2026-09-01	2027-01-20
8218	2	2026-09-01	2027-01-20
8219	1	2026-09-01	2027-01-20
8220	2	2026-09-01	2027-01-20
8221	1	2026-09-01	2027-01-20
8222	2	2026-09-01	2027-01-20
8223	1	2026-09-01	2027-01-20
8224	2	2026-09-01	2027-01-20
8225	1	2026-09-01	2027-01-20
8226	2	2026-09-01	2027-01-20
8227	1	2026-09-01	2027-01-20
8228	2	2026-09-01	2027-01-20
8229	1	2026-09-01	2027-01-20
8230	2	2026-09-01	2027-01-20
8231	1	2026-09-01	2027-01-20
8232	2	2026-09-01	2027-01-20
8233	1	2026-09-01	2027-01-20
8234	2	2026-09-01	2027-01-20
8235	1	2026-09-01	2027-01-20
8236	2	2026-09-01	2027-01-20
8237	1	2026-09-01	2027-01-20
8238	2	2026-09-01	2027-01-20
8239	1	2026-09-01	2027-01-20
8240	2	2026-09-01	2027-01-20
8241	1	2026-09-01	2027-01-20
8242	2	2026-09-01	2027-01-20
8243	1	2026-09-01	2027-01-20
8244	2	2026-09-01	2027-01-20
8245	1	2026-09-01	2027-01-20
8246	2	2026-09-01	2027-01-20
8247	1	2026-09-01	2027-01-20
8248	2	2026-09-01	2027-01-20
8249	1	2026-09-01	2027-01-20
8250	2	2026-09-01	2027-01-20
8251	1	2026-09-01	2027-01-20
8252	2	2026-09-01	2027-01-20
8253	1	2026-09-01	2027-01-20
8254	2	2026-09-01	2027-01-20
8255	1	2026-09-01	2027-01-20
8256	2	2026-09-01	2027-01-20
8257	1	2026-09-01	2027-01-20
8258	2	2026-09-01	2027-01-20
8259	1	2026-09-01	2027-01-20
8260	2	2026-09-01	2027-01-20
8261	1	2026-09-01	2027-01-20
8262	2	2026-09-01	2027-01-20
8263	1	2026-09-01	2027-01-20
8264	2	2026-09-01	2027-01-20
8265	1	2026-09-01	2027-01-20
8266	2	2026-09-01	2027-01-20
8267	1	2026-09-01	2027-01-20
8268	2	2026-09-01	2027-01-20
8269	1	2026-09-01	2027-01-20
8270	2	2026-09-01	2027-01-20
8271	1	2026-09-01	2027-01-20
8272	2	2026-09-01	2027-01-20
8273	1	2026-09-01	2027-01-20
8274	2	2026-09-01	2027-01-20
8275	1	2026-09-01	2027-01-20
8276	2	2026-09-01	2027-01-20
8277	1	2026-09-01	2027-01-20
8278	2	2026-09-01	2027-01-20
8279	1	2026-09-01	2027-01-20
8280	2	2026-09-01	2027-01-20
8281	1	2026-09-01	2027-01-20
8282	2	2026-09-01	2027-01-20
8283	1	2026-09-01	2027-01-20
8284	2	2026-09-01	2027-01-20
8285	1	2026-09-01	2027-01-20
8286	2	2026-09-01	2027-01-20
8287	1	2026-09-01	2027-01-20
8288	2	2026-09-01	2027-01-20
8289	1	2026-09-01	2027-01-20
8290	2	2026-09-01	2027-01-20
8291	1	2026-09-01	2027-01-20
8292	2	2026-09-01	2027-01-20
8293	1	2026-09-01	2027-01-20
8294	2	2026-09-01	2027-01-20
8295	1	2026-09-01	2027-01-20
8296	2	2026-09-01	2027-01-20
8297	1	2026-09-01	2027-01-20
8298	2	2026-09-01	2027-01-20
8299	1	2026-09-01	2027-01-20
8300	2	2026-09-01	2027-01-20
8301	1	2026-09-01	2027-01-20
8302	2	2026-09-01	2027-01-20
8303	1	2026-09-01	2027-01-20
8304	2	2026-09-01	2027-01-20
8305	1	2026-09-01	2027-01-20
8306	2	2026-09-01	2027-01-20
8307	1	2026-09-01	2027-01-20
8308	2	2026-09-01	2027-01-20
8309	1	2026-09-01	2027-01-20
8310	2	2026-09-01	2027-01-20
8311	1	2026-09-01	2027-01-20
8312	2	2026-09-01	2027-01-20
8313	1	2026-09-01	2027-01-20
8314	2	2026-09-01	2027-01-20
8315	1	2026-09-01	2027-01-20
8316	2	2026-09-01	2027-01-20
8317	1	2026-09-01	2027-01-20
8318	2	2026-09-01	2027-01-20
8319	1	2026-09-01	2027-01-20
8320	2	2026-09-01	2027-01-20
8321	1	2026-09-01	2027-01-20
8322	2	2026-09-01	2027-01-20
8323	1	2026-09-01	2027-01-20
8324	2	2026-09-01	2027-01-20
8325	1	2026-09-01	2027-01-20
8326	2	2026-09-01	2027-01-20
8327	1	2026-09-01	2027-01-20
8328	2	2026-09-01	2027-01-20
8329	1	2026-09-01	2027-01-20
8330	2	2026-09-01	2027-01-20
8331	1	2026-09-01	2027-01-20
8332	2	2026-09-01	2027-01-20
8333	1	2026-09-01	2027-01-20
8334	2	2026-09-01	2027-01-20
8335	1	2026-09-01	2027-01-20
8336	2	2026-09-01	2027-01-20
8337	1	2026-09-01	2027-01-20
8338	2	2026-09-01	2027-01-20
8339	1	2026-09-01	2027-01-20
8340	2	2026-09-01	2027-01-20
8341	1	2026-09-01	2027-01-20
8342	2	2026-09-01	2027-01-20
8343	1	2026-09-01	2027-01-20
8344	2	2026-09-01	2027-01-20
8345	1	2026-09-01	2027-01-20
8346	2	2026-09-01	2027-01-20
8347	1	2026-09-01	2027-01-20
8348	2	2026-09-01	2027-01-20
8349	1	2026-09-01	2027-01-20
8350	2	2026-09-01	2027-01-20
8351	1	2026-09-01	2027-01-20
8352	2	2026-09-01	2027-01-20
8353	1	2026-09-01	2027-01-20
8354	2	2026-09-01	2027-01-20
8355	1	2026-09-01	2027-01-20
8356	2	2026-09-01	2027-01-20
8357	1	2026-09-01	2027-01-20
8358	2	2026-09-01	2027-01-20
8359	1	2026-09-01	2027-01-20
8360	2	2026-09-01	2027-01-20
8361	1	2026-09-01	2027-01-20
8362	2	2026-09-01	2027-01-20
8363	1	2026-09-01	2027-01-20
8364	2	2026-09-01	2027-01-20
8365	1	2026-09-01	2027-01-20
8366	2	2026-09-01	2027-01-20
8367	1	2026-09-01	2027-01-20
8368	2	2026-09-01	2027-01-20
8369	1	2026-09-01	2027-01-20
8370	2	2026-09-01	2027-01-20
8371	1	2026-09-01	2027-01-20
8372	2	2026-09-01	2027-01-20
8373	1	2026-09-01	2027-01-20
8374	2	2026-09-01	2027-01-20
8375	1	2026-09-01	2027-01-20
8376	2	2026-09-01	2027-01-20
8377	1	2026-09-01	2027-01-20
8378	2	2026-09-01	2027-01-20
8379	1	2026-09-01	2027-01-20
8380	2	2026-09-01	2027-01-20
8381	1	2026-09-01	2027-01-20
8382	2	2026-09-01	2027-01-20
8383	1	2026-09-01	2027-01-20
8384	2	2026-09-01	2027-01-20
8385	1	2026-09-01	2027-01-20
8386	2	2026-09-01	2027-01-20
8387	1	2026-09-01	2027-01-20
8388	2	2026-09-01	2027-01-20
8389	1	2026-09-01	2027-01-20
8390	2	2026-09-01	2027-01-20
8391	1	2026-09-01	2027-01-20
8392	2	2026-09-01	2027-01-20
8393	1	2026-09-01	2027-01-20
8394	2	2026-09-01	2027-01-20
8395	1	2026-09-01	2027-01-20
8396	2	2026-09-01	2027-01-20
8397	1	2026-09-01	2027-01-20
8398	2	2026-09-01	2027-01-20
8399	1	2026-09-01	2027-01-20
8400	2	2026-09-01	2027-01-20
8401	1	2026-09-01	2027-01-20
8402	2	2026-09-01	2027-01-20
8403	1	2026-09-01	2027-01-20
8404	2	2026-09-01	2027-01-20
8405	1	2026-09-01	2027-01-20
8406	2	2026-09-01	2027-01-20
8407	1	2026-09-01	2027-01-20
8408	2	2026-09-01	2027-01-20
8409	1	2026-09-01	2027-01-20
8410	2	2026-09-01	2027-01-20
8411	1	2026-09-01	2027-01-20
8412	2	2026-09-01	2027-01-20
8413	1	2026-09-01	2027-01-20
8414	2	2026-09-01	2027-01-20
8415	1	2026-09-01	2027-01-20
8416	2	2026-09-01	2027-01-20
8417	1	2026-09-01	2027-01-20
8418	2	2026-09-01	2027-01-20
8419	1	2026-09-01	2027-01-20
8420	2	2026-09-01	2027-01-20
8421	1	2026-09-01	2027-01-20
8422	2	2026-09-01	2027-01-20
8423	1	2026-09-01	2027-01-20
8424	2	2026-09-01	2027-01-20
8425	1	2026-09-01	2027-01-20
8426	2	2026-09-01	2027-01-20
8427	1	2026-09-01	2027-01-20
8428	2	2026-09-01	2027-01-20
8429	1	2026-09-01	2027-01-20
8430	2	2026-09-01	2027-01-20
8431	1	2026-09-01	2027-01-20
8432	2	2026-09-01	2027-01-20
8433	1	2026-09-01	2027-01-20
8434	2	2026-09-01	2027-01-20
8435	1	2026-09-01	2027-01-20
8436	2	2026-09-01	2027-01-20
8437	1	2026-09-01	2027-01-20
8438	2	2026-09-01	2027-01-20
8439	1	2026-09-01	2027-01-20
8440	2	2026-09-01	2027-01-20
8441	1	2026-09-01	2027-01-20
8442	2	2026-09-01	2027-01-20
8443	1	2026-09-01	2027-01-20
8444	2	2026-09-01	2027-01-20
8445	1	2026-09-01	2027-01-20
8446	2	2026-09-01	2027-01-20
8447	1	2026-09-01	2027-01-20
8448	2	2026-09-01	2027-01-20
8449	1	2026-09-01	2027-01-20
8450	2	2026-09-01	2027-01-20
8451	1	2026-09-01	2027-01-20
8452	2	2026-09-01	2027-01-20
8453	1	2026-09-01	2027-01-20
8454	2	2026-09-01	2027-01-20
8455	1	2026-09-01	2027-01-20
8456	2	2026-09-01	2027-01-20
8457	1	2026-09-01	2027-01-20
8458	2	2026-09-01	2027-01-20
8459	1	2026-09-01	2027-01-20
8460	2	2026-09-01	2027-01-20
8461	1	2026-09-01	2027-01-20
8462	2	2026-09-01	2027-01-20
8463	1	2026-09-01	2027-01-20
8464	2	2026-09-01	2027-01-20
8465	1	2026-09-01	2027-01-20
8466	2	2026-09-01	2027-01-20
8467	1	2026-09-01	2027-01-20
8468	2	2026-09-01	2027-01-20
8469	1	2026-09-01	2027-01-20
8470	2	2026-09-01	2027-01-20
8471	1	2026-09-01	2027-01-20
8472	2	2026-09-01	2027-01-20
8473	1	2026-09-01	2027-01-20
8474	2	2026-09-01	2027-01-20
8475	1	2026-09-01	2027-01-20
8476	2	2026-09-01	2027-01-20
8477	1	2026-09-01	2027-01-20
8478	2	2026-09-01	2027-01-20
8479	1	2026-09-01	2027-01-20
8480	2	2026-09-01	2027-01-20
8481	1	2026-09-01	2027-01-20
8482	2	2026-09-01	2027-01-20
8483	1	2026-09-01	2027-01-20
8484	2	2026-09-01	2027-01-20
8485	1	2026-09-01	2027-01-20
8486	2	2026-09-01	2027-01-20
8487	1	2026-09-01	2027-01-20
8488	2	2026-09-01	2027-01-20
8489	1	2026-09-01	2027-01-20
8490	2	2026-09-01	2027-01-20
8491	1	2026-09-01	2027-01-20
8492	2	2026-09-01	2027-01-20
8493	1	2026-09-01	2027-01-20
8494	2	2026-09-01	2027-01-20
8495	1	2026-09-01	2027-01-20
8496	2	2026-09-01	2027-01-20
8497	1	2026-09-01	2027-01-20
8498	2	2026-09-01	2027-01-20
8499	1	2026-09-01	2027-01-20
8500	2	2026-09-01	2027-01-20
8501	1	2026-09-01	2027-01-20
8502	2	2026-09-01	2027-01-20
8503	1	2026-09-01	2027-01-20
8504	2	2026-09-01	2027-01-20
8505	1	2026-09-01	2027-01-20
8506	2	2026-09-01	2027-01-20
8507	1	2026-09-01	2027-01-20
8508	2	2026-09-01	2027-01-20
8509	1	2026-09-01	2027-01-20
8510	2	2026-09-01	2027-01-20
8511	1	2026-09-01	2027-01-20
8512	2	2026-09-01	2027-01-20
8513	1	2026-09-01	2027-01-20
8514	2	2026-09-01	2027-01-20
8515	1	2026-09-01	2027-01-20
8516	2	2026-09-01	2027-01-20
8517	1	2026-09-01	2027-01-20
8518	2	2026-09-01	2027-01-20
8519	1	2026-09-01	2027-01-20
8520	2	2026-09-01	2027-01-20
8521	1	2026-09-01	2027-01-20
8522	2	2026-09-01	2027-01-20
8523	1	2026-09-01	2027-01-20
8524	2	2026-09-01	2027-01-20
8525	1	2026-09-01	2027-01-20
8526	2	2026-09-01	2027-01-20
8527	1	2026-09-01	2027-01-20
8528	2	2026-09-01	2027-01-20
8529	1	2026-09-01	2027-01-20
8530	2	2026-09-01	2027-01-20
8531	1	2026-09-01	2027-01-20
8532	2	2026-09-01	2027-01-20
8533	1	2026-09-01	2027-01-20
8534	2	2026-09-01	2027-01-20
8535	1	2026-09-01	2027-01-20
8536	2	2026-09-01	2027-01-20
8537	1	2026-09-01	2027-01-20
8538	2	2026-09-01	2027-01-20
8539	1	2026-09-01	2027-01-20
8540	2	2026-09-01	2027-01-20
8541	1	2026-09-01	2027-01-20
8542	2	2026-09-01	2027-01-20
8543	1	2026-09-01	2027-01-20
8544	2	2026-09-01	2027-01-20
8545	1	2026-09-01	2027-01-20
8546	2	2026-09-01	2027-01-20
8547	1	2026-09-01	2027-01-20
8548	2	2026-09-01	2027-01-20
8549	1	2026-09-01	2027-01-20
8550	2	2026-09-01	2027-01-20
8551	1	2026-09-01	2027-01-20
8552	2	2026-09-01	2027-01-20
8553	1	2026-09-01	2027-01-20
8554	2	2026-09-01	2027-01-20
8555	1	2026-09-01	2027-01-20
8556	2	2026-09-01	2027-01-20
8557	1	2026-09-01	2027-01-20
8558	2	2026-09-01	2027-01-20
8559	1	2026-09-01	2027-01-20
8560	2	2026-09-01	2027-01-20
8561	1	2026-09-01	2027-01-20
8562	2	2026-09-01	2027-01-20
8563	1	2026-09-01	2027-01-20
8564	2	2026-09-01	2027-01-20
8565	1	2026-09-01	2027-01-20
8566	2	2026-09-01	2027-01-20
8567	1	2026-09-01	2027-01-20
8568	2	2026-09-01	2027-01-20
8569	1	2026-09-01	2027-01-20
8570	2	2026-09-01	2027-01-20
8571	1	2026-09-01	2027-01-20
8572	2	2026-09-01	2027-01-20
8573	1	2026-09-01	2027-01-20
8574	2	2026-09-01	2027-01-20
8575	1	2026-09-01	2027-01-20
8576	2	2026-09-01	2027-01-20
8577	1	2026-09-01	2027-01-20
8578	2	2026-09-01	2027-01-20
8579	1	2026-09-01	2027-01-20
8580	2	2026-09-01	2027-01-20
8581	1	2026-09-01	2027-01-20
8582	2	2026-09-01	2027-01-20
8583	1	2026-09-01	2027-01-20
8584	2	2026-09-01	2027-01-20
8585	1	2026-09-01	2027-01-20
8586	2	2026-09-01	2027-01-20
8587	1	2026-09-01	2027-01-20
8588	2	2026-09-01	2027-01-20
8589	1	2026-09-01	2027-01-20
8590	2	2026-09-01	2027-01-20
8591	1	2026-09-01	2027-01-20
8592	2	2026-09-01	2027-01-20
8593	1	2026-09-01	2027-01-20
8594	2	2026-09-01	2027-01-20
8595	1	2026-09-01	2027-01-20
8596	2	2026-09-01	2027-01-20
8597	1	2026-09-01	2027-01-20
8598	2	2026-09-01	2027-01-20
8599	1	2026-09-01	2027-01-20
8600	2	2026-09-01	2027-01-20
8601	1	2026-09-01	2027-01-20
8602	2	2026-09-01	2027-01-20
8603	1	2026-09-01	2027-01-20
8604	2	2026-09-01	2027-01-20
8605	1	2026-09-01	2027-01-20
8606	2	2026-09-01	2027-01-20
8607	1	2026-09-01	2027-01-20
8608	2	2026-09-01	2027-01-20
8609	1	2026-09-01	2027-01-20
8610	2	2026-09-01	2027-01-20
8611	1	2026-09-01	2027-01-20
8612	2	2026-09-01	2027-01-20
8613	1	2026-09-01	2027-01-20
8614	2	2026-09-01	2027-01-20
8615	1	2026-09-01	2027-01-20
8616	2	2026-09-01	2027-01-20
8617	1	2026-09-01	2027-01-20
8618	2	2026-09-01	2027-01-20
8619	1	2026-09-01	2027-01-20
8620	2	2026-09-01	2027-01-20
8621	1	2026-09-01	2027-01-20
8622	2	2026-09-01	2027-01-20
8623	1	2026-09-01	2027-01-20
8624	2	2026-09-01	2027-01-20
8625	1	2026-09-01	2027-01-20
8626	2	2026-09-01	2027-01-20
8627	1	2026-09-01	2027-01-20
8628	2	2026-09-01	2027-01-20
8629	1	2026-09-01	2027-01-20
8630	2	2026-09-01	2027-01-20
8631	1	2026-09-01	2027-01-20
8632	2	2026-09-01	2027-01-20
8633	1	2026-09-01	2027-01-20
8634	2	2026-09-01	2027-01-20
8635	1	2026-09-01	2027-01-20
8636	2	2026-09-01	2027-01-20
8637	1	2026-09-01	2027-01-20
8638	2	2026-09-01	2027-01-20
8639	1	2026-09-01	2027-01-20
8640	2	2026-09-01	2027-01-20
8641	1	2026-09-01	2027-01-20
8642	2	2026-09-01	2027-01-20
8643	1	2026-09-01	2027-01-20
8644	2	2026-09-01	2027-01-20
8645	1	2026-09-01	2027-01-20
8646	2	2026-09-01	2027-01-20
8647	1	2026-09-01	2027-01-20
8648	2	2026-09-01	2027-01-20
8649	1	2026-09-01	2027-01-20
8650	2	2026-09-01	2027-01-20
8651	1	2026-09-01	2027-01-20
8652	2	2026-09-01	2027-01-20
8653	1	2026-09-01	2027-01-20
8654	2	2026-09-01	2027-01-20
8655	1	2026-09-01	2027-01-20
8656	2	2026-09-01	2027-01-20
8657	1	2026-09-01	2027-01-20
8658	2	2026-09-01	2027-01-20
8659	1	2026-09-01	2027-01-20
8660	2	2026-09-01	2027-01-20
8661	1	2026-09-01	2027-01-20
8662	2	2026-09-01	2027-01-20
8663	1	2026-09-01	2027-01-20
8664	2	2026-09-01	2027-01-20
8665	1	2026-09-01	2027-01-20
8666	2	2026-09-01	2027-01-20
8667	1	2026-09-01	2027-01-20
8668	2	2026-09-01	2027-01-20
8669	1	2026-09-01	2027-01-20
8670	2	2026-09-01	2027-01-20
8671	1	2026-09-01	2027-01-20
8672	2	2026-09-01	2027-01-20
8673	1	2026-09-01	2027-01-20
8674	2	2026-09-01	2027-01-20
8675	1	2026-09-01	2027-01-20
8676	2	2026-09-01	2027-01-20
8677	1	2026-09-01	2027-01-20
8678	2	2026-09-01	2027-01-20
8679	1	2026-09-01	2027-01-20
8680	2	2026-09-01	2027-01-20
8681	1	2026-09-01	2027-01-20
8682	2	2026-09-01	2027-01-20
8683	1	2026-09-01	2027-01-20
8684	2	2026-09-01	2027-01-20
8685	1	2026-09-01	2027-01-20
8686	2	2026-09-01	2027-01-20
8687	1	2026-09-01	2027-01-20
8688	2	2026-09-01	2027-01-20
8689	1	2026-09-01	2027-01-20
8690	2	2026-09-01	2027-01-20
8691	1	2026-09-01	2027-01-20
8692	2	2026-09-01	2027-01-20
8693	1	2026-09-01	2027-01-20
8694	2	2026-09-01	2027-01-20
8695	1	2026-09-01	2027-01-20
8696	2	2026-09-01	2027-01-20
8697	1	2026-09-01	2027-01-20
8698	2	2026-09-01	2027-01-20
8699	1	2026-09-01	2027-01-20
8700	2	2026-09-01	2027-01-20
8701	1	2026-09-01	2027-01-20
8702	2	2026-09-01	2027-01-20
8703	1	2026-09-01	2027-01-20
8704	2	2026-09-01	2027-01-20
8705	1	2026-09-01	2027-01-20
8706	2	2026-09-01	2027-01-20
8707	1	2026-09-01	2027-01-20
8708	2	2026-09-01	2027-01-20
8709	1	2026-09-01	2027-01-20
8710	2	2026-09-01	2027-01-20
8711	1	2026-09-01	2027-01-20
8712	2	2026-09-01	2027-01-20
8713	1	2026-09-01	2027-01-20
8714	2	2026-09-01	2027-01-20
8715	1	2026-09-01	2027-01-20
8716	2	2026-09-01	2027-01-20
8717	1	2026-09-01	2027-01-20
8718	2	2026-09-01	2027-01-20
8719	1	2026-09-01	2027-01-20
8720	2	2026-09-01	2027-01-20
8721	1	2026-09-01	2027-01-20
8722	2	2026-09-01	2027-01-20
8723	1	2026-09-01	2027-01-20
8724	2	2026-09-01	2027-01-20
8725	1	2026-09-01	2027-01-20
8726	2	2026-09-01	2027-01-20
8727	1	2026-09-01	2027-01-20
8728	2	2026-09-01	2027-01-20
8729	1	2026-09-01	2027-01-20
8730	2	2026-09-01	2027-01-20
8731	1	2026-09-01	2027-01-20
8732	2	2026-09-01	2027-01-20
8733	1	2026-09-01	2027-01-20
8734	2	2026-09-01	2027-01-20
8735	1	2026-09-01	2027-01-20
8736	2	2026-09-01	2027-01-20
8737	1	2026-09-01	2027-01-20
8738	2	2026-09-01	2027-01-20
8739	1	2026-09-01	2027-01-20
8740	2	2026-09-01	2027-01-20
8741	1	2026-09-01	2027-01-20
8742	2	2026-09-01	2027-01-20
8743	1	2026-09-01	2027-01-20
8744	2	2026-09-01	2027-01-20
8745	1	2026-09-01	2027-01-20
8746	2	2026-09-01	2027-01-20
8747	1	2026-09-01	2027-01-20
8748	2	2026-09-01	2027-01-20
8749	1	2026-09-01	2027-01-20
8750	2	2026-09-01	2027-01-20
8751	1	2026-09-01	2027-01-20
8752	2	2026-09-01	2027-01-20
8753	1	2026-09-01	2027-01-20
8754	2	2026-09-01	2027-01-20
8755	1	2026-09-01	2027-01-20
8756	2	2026-09-01	2027-01-20
8757	1	2026-09-01	2027-01-20
8758	2	2026-09-01	2027-01-20
8759	1	2026-09-01	2027-01-20
8760	2	2026-09-01	2027-01-20
8761	1	2026-09-01	2027-01-20
8762	2	2026-09-01	2027-01-20
8763	1	2026-09-01	2027-01-20
8764	2	2026-09-01	2027-01-20
8765	1	2026-09-01	2027-01-20
8766	2	2026-09-01	2027-01-20
8767	1	2026-09-01	2027-01-20
8768	2	2026-09-01	2027-01-20
8769	1	2026-09-01	2027-01-20
8770	2	2026-09-01	2027-01-20
8771	1	2026-09-01	2027-01-20
8772	2	2026-09-01	2027-01-20
8773	1	2026-09-01	2027-01-20
8774	2	2026-09-01	2027-01-20
8775	1	2026-09-01	2027-01-20
8776	2	2026-09-01	2027-01-20
8777	1	2026-09-01	2027-01-20
8778	2	2026-09-01	2027-01-20
8779	1	2026-09-01	2027-01-20
8780	2	2026-09-01	2027-01-20
8781	1	2026-09-01	2027-01-20
8782	2	2026-09-01	2027-01-20
8783	1	2026-09-01	2027-01-20
8784	2	2026-09-01	2027-01-20
8785	1	2026-09-01	2027-01-20
8786	2	2026-09-01	2027-01-20
8787	1	2026-09-01	2027-01-20
8788	2	2026-09-01	2027-01-20
8789	1	2026-09-01	2027-01-20
8790	2	2026-09-01	2027-01-20
8791	1	2026-09-01	2027-01-20
8792	2	2026-09-01	2027-01-20
8793	1	2026-09-01	2027-01-20
8794	2	2026-09-01	2027-01-20
8795	1	2026-09-01	2027-01-20
8796	2	2026-09-01	2027-01-20
8797	1	2026-09-01	2027-01-20
8798	2	2026-09-01	2027-01-20
8799	1	2026-09-01	2027-01-20
8800	2	2026-09-01	2027-01-20
8801	1	2026-09-01	2027-01-20
8802	2	2026-09-01	2027-01-20
8803	1	2026-09-01	2027-01-20
8804	2	2026-09-01	2027-01-20
8805	1	2026-09-01	2027-01-20
8806	2	2026-09-01	2027-01-20
8807	1	2026-09-01	2027-01-20
8808	2	2026-09-01	2027-01-20
8809	1	2026-09-01	2027-01-20
8810	2	2026-09-01	2027-01-20
8811	1	2026-09-01	2027-01-20
8812	2	2026-09-01	2027-01-20
8813	1	2026-09-01	2027-01-20
8814	2	2026-09-01	2027-01-20
8815	1	2026-09-01	2027-01-20
8816	2	2026-09-01	2027-01-20
8817	1	2026-09-01	2027-01-20
8818	2	2026-09-01	2027-01-20
8819	1	2026-09-01	2027-01-20
8820	2	2026-09-01	2027-01-20
8821	1	2026-09-01	2027-01-20
8822	2	2026-09-01	2027-01-20
8823	1	2026-09-01	2027-01-20
8824	2	2026-09-01	2027-01-20
8825	1	2026-09-01	2027-01-20
8826	2	2026-09-01	2027-01-20
8827	1	2026-09-01	2027-01-20
8828	2	2026-09-01	2027-01-20
8829	1	2026-09-01	2027-01-20
8830	2	2026-09-01	2027-01-20
8831	1	2026-09-01	2027-01-20
8832	2	2026-09-01	2027-01-20
8833	1	2026-09-01	2027-01-20
8834	2	2026-09-01	2027-01-20
8835	1	2026-09-01	2027-01-20
8836	2	2026-09-01	2027-01-20
8837	1	2026-09-01	2027-01-20
8838	2	2026-09-01	2027-01-20
8839	1	2026-09-01	2027-01-20
8840	2	2026-09-01	2027-01-20
8841	1	2026-09-01	2027-01-20
8842	2	2026-09-01	2027-01-20
8843	1	2026-09-01	2027-01-20
8844	2	2026-09-01	2027-01-20
8845	1	2026-09-01	2027-01-20
8846	2	2026-09-01	2027-01-20
8847	1	2026-09-01	2027-01-20
8848	2	2026-09-01	2027-01-20
8849	1	2026-09-01	2027-01-20
8850	2	2026-09-01	2027-01-20
8851	1	2026-09-01	2027-01-20
8852	2	2026-09-01	2027-01-20
8853	1	2026-09-01	2027-01-20
8854	2	2026-09-01	2027-01-20
8855	1	2026-09-01	2027-01-20
8856	2	2026-09-01	2027-01-20
8857	1	2026-09-01	2027-01-20
8858	2	2026-09-01	2027-01-20
8859	1	2026-09-01	2027-01-20
8860	2	2026-09-01	2027-01-20
8861	1	2026-09-01	2027-01-20
8862	2	2026-09-01	2027-01-20
8863	1	2026-09-01	2027-01-20
8864	2	2026-09-01	2027-01-20
8865	1	2026-09-01	2027-01-20
8866	2	2026-09-01	2027-01-20
8867	1	2026-09-01	2027-01-20
8868	2	2026-09-01	2027-01-20
8869	1	2026-09-01	2027-01-20
8870	2	2026-09-01	2027-01-20
8871	1	2026-09-01	2027-01-20
8872	2	2026-09-01	2027-01-20
8873	1	2026-09-01	2027-01-20
8874	2	2026-09-01	2027-01-20
8875	1	2026-09-01	2027-01-20
8876	2	2026-09-01	2027-01-20
8877	1	2026-09-01	2027-01-20
8878	2	2026-09-01	2027-01-20
8879	1	2026-09-01	2027-01-20
8880	2	2026-09-01	2027-01-20
8881	1	2026-09-01	2027-01-20
8882	2	2026-09-01	2027-01-20
8883	1	2026-09-01	2027-01-20
8884	2	2026-09-01	2027-01-20
8885	1	2026-09-01	2027-01-20
8886	2	2026-09-01	2027-01-20
8887	1	2026-09-01	2027-01-20
8888	2	2026-09-01	2027-01-20
8889	1	2026-09-01	2027-01-20
8890	2	2026-09-01	2027-01-20
8891	1	2026-09-01	2027-01-20
8892	2	2026-09-01	2027-01-20
8893	1	2026-09-01	2027-01-20
8894	2	2026-09-01	2027-01-20
8895	1	2026-09-01	2027-01-20
8896	2	2026-09-01	2027-01-20
8897	1	2026-09-01	2027-01-20
8898	2	2026-09-01	2027-01-20
8899	1	2026-09-01	2027-01-20
8900	2	2026-09-01	2027-01-20
8901	1	2026-09-01	2027-01-20
8902	2	2026-09-01	2027-01-20
8903	1	2026-09-01	2027-01-20
8904	2	2026-09-01	2027-01-20
8905	1	2026-09-01	2027-01-20
8906	2	2026-09-01	2027-01-20
8907	1	2026-09-01	2027-01-20
8908	2	2026-09-01	2027-01-20
8909	1	2026-09-01	2027-01-20
8910	2	2026-09-01	2027-01-20
8911	1	2026-09-01	2027-01-20
8912	2	2026-09-01	2027-01-20
8913	1	2026-09-01	2027-01-20
8914	2	2026-09-01	2027-01-20
8915	1	2026-09-01	2027-01-20
8916	2	2026-09-01	2027-01-20
8917	1	2026-09-01	2027-01-20
8918	2	2026-09-01	2027-01-20
8919	1	2026-09-01	2027-01-20
8920	2	2026-09-01	2027-01-20
8921	1	2026-09-01	2027-01-20
8922	2	2026-09-01	2027-01-20
8923	1	2026-09-01	2027-01-20
8924	2	2026-09-01	2027-01-20
8925	1	2026-09-01	2027-01-20
8926	2	2026-09-01	2027-01-20
8927	1	2026-09-01	2027-01-20
8928	2	2026-09-01	2027-01-20
8929	1	2026-09-01	2027-01-20
8930	2	2026-09-01	2027-01-20
8931	1	2026-09-01	2027-01-20
8932	2	2026-09-01	2027-01-20
8933	1	2026-09-01	2027-01-20
8934	2	2026-09-01	2027-01-20
8935	1	2026-09-01	2027-01-20
8936	2	2026-09-01	2027-01-20
8937	1	2026-09-01	2027-01-20
8938	2	2026-09-01	2027-01-20
8939	1	2026-09-01	2027-01-20
8940	2	2026-09-01	2027-01-20
8941	1	2026-09-01	2027-01-20
8942	2	2026-09-01	2027-01-20
8943	1	2026-09-01	2027-01-20
8944	2	2026-09-01	2027-01-20
8945	1	2026-09-01	2027-01-20
8946	2	2026-09-01	2027-01-20
8947	1	2026-09-01	2027-01-20
8948	2	2026-09-01	2027-01-20
8949	1	2026-09-01	2027-01-20
8950	2	2026-09-01	2027-01-20
8951	1	2026-09-01	2027-01-20
8952	2	2026-09-01	2027-01-20
8953	1	2026-09-01	2027-01-20
8954	2	2026-09-01	2027-01-20
8955	1	2026-09-01	2027-01-20
8956	2	2026-09-01	2027-01-20
8957	1	2026-09-01	2027-01-20
8958	2	2026-09-01	2027-01-20
8959	1	2026-09-01	2027-01-20
8960	2	2026-09-01	2027-01-20
8961	1	2026-09-01	2027-01-20
8962	2	2026-09-01	2027-01-20
8963	1	2026-09-01	2027-01-20
8964	2	2026-09-01	2027-01-20
8965	1	2026-09-01	2027-01-20
8966	2	2026-09-01	2027-01-20
8967	1	2026-09-01	2027-01-20
8968	2	2026-09-01	2027-01-20
8969	1	2026-09-01	2027-01-20
8970	2	2026-09-01	2027-01-20
8971	1	2026-09-01	2027-01-20
8972	2	2026-09-01	2027-01-20
8973	1	2026-09-01	2027-01-20
8974	2	2026-09-01	2027-01-20
8975	1	2026-09-01	2027-01-20
8976	2	2026-09-01	2027-01-20
8977	1	2026-09-01	2027-01-20
8978	2	2026-09-01	2027-01-20
8979	1	2026-09-01	2027-01-20
8980	2	2026-09-01	2027-01-20
8981	1	2026-09-01	2027-01-20
8982	2	2026-09-01	2027-01-20
8983	1	2026-09-01	2027-01-20
8984	2	2026-09-01	2027-01-20
8985	1	2026-09-01	2027-01-20
8986	2	2026-09-01	2027-01-20
8987	1	2026-09-01	2027-01-20
8988	2	2026-09-01	2027-01-20
8989	1	2026-09-01	2027-01-20
8990	2	2026-09-01	2027-01-20
8991	1	2026-09-01	2027-01-20
8992	2	2026-09-01	2027-01-20
8993	1	2026-09-01	2027-01-20
8994	2	2026-09-01	2027-01-20
8995	1	2026-09-01	2027-01-20
8996	2	2026-09-01	2027-01-20
8997	1	2026-09-01	2027-01-20
8998	2	2026-09-01	2027-01-20
8999	1	2026-09-01	2027-01-20
9000	2	2026-09-01	2027-01-20
9001	1	2026-09-01	2027-01-20
9002	2	2026-09-01	2027-01-20
9003	1	2026-09-01	2027-01-20
9004	2	2026-09-01	2027-01-20
9005	1	2026-09-01	2027-01-20
9006	2	2026-09-01	2027-01-20
9007	1	2026-09-01	2027-01-20
9008	2	2026-09-01	2027-01-20
9009	1	2026-09-01	2027-01-20
9010	2	2026-09-01	2027-01-20
9011	1	2026-09-01	2027-01-20
9012	2	2026-09-01	2027-01-20
9013	1	2026-09-01	2027-01-20
9014	2	2026-09-01	2027-01-20
9015	1	2026-09-01	2027-01-20
9016	2	2026-09-01	2027-01-20
9017	1	2026-09-01	2027-01-20
9018	2	2026-09-01	2027-01-20
9019	1	2026-09-01	2027-01-20
9020	2	2026-09-01	2027-01-20
9021	1	2026-09-01	2027-01-20
9022	2	2026-09-01	2027-01-20
9023	1	2026-09-01	2027-01-20
9024	2	2026-09-01	2027-01-20
9025	1	2026-09-01	2027-01-20
9026	2	2026-09-01	2027-01-20
9027	1	2026-09-01	2027-01-20
9028	2	2026-09-01	2027-01-20
9029	1	2026-09-01	2027-01-20
9030	2	2026-09-01	2027-01-20
9031	1	2026-09-01	2027-01-20
9032	2	2026-09-01	2027-01-20
9033	1	2026-09-01	2027-01-20
9034	2	2026-09-01	2027-01-20
9035	1	2026-09-01	2027-01-20
9036	2	2026-09-01	2027-01-20
9037	1	2026-09-01	2027-01-20
9038	2	2026-09-01	2027-01-20
9039	1	2026-09-01	2027-01-20
9040	2	2026-09-01	2027-01-20
9041	1	2026-09-01	2027-01-20
9042	2	2026-09-01	2027-01-20
9043	1	2026-09-01	2027-01-20
9044	2	2026-09-01	2027-01-20
9045	1	2026-09-01	2027-01-20
9046	2	2026-09-01	2027-01-20
9047	1	2026-09-01	2027-01-20
9048	2	2026-09-01	2027-01-20
9049	1	2026-09-01	2027-01-20
9050	2	2026-09-01	2027-01-20
9051	1	2026-09-01	2027-01-20
9052	2	2026-09-01	2027-01-20
9053	1	2026-09-01	2027-01-20
9054	2	2026-09-01	2027-01-20
9055	1	2026-09-01	2027-01-20
9056	2	2026-09-01	2027-01-20
9057	1	2026-09-01	2027-01-20
9058	2	2026-09-01	2027-01-20
9059	1	2026-09-01	2027-01-20
9060	2	2026-09-01	2027-01-20
9061	1	2026-09-01	2027-01-20
9062	2	2026-09-01	2027-01-20
9063	1	2026-09-01	2027-01-20
9064	2	2026-09-01	2027-01-20
9065	1	2026-09-01	2027-01-20
9066	2	2026-09-01	2027-01-20
9067	1	2026-09-01	2027-01-20
9068	2	2026-09-01	2027-01-20
9069	1	2026-09-01	2027-01-20
9070	2	2026-09-01	2027-01-20
9071	1	2026-09-01	2027-01-20
9072	2	2026-09-01	2027-01-20
9073	1	2026-09-01	2027-01-20
9074	2	2026-09-01	2027-01-20
9075	1	2026-09-01	2027-01-20
9076	2	2026-09-01	2027-01-20
9077	1	2026-09-01	2027-01-20
9078	2	2026-09-01	2027-01-20
9079	1	2026-09-01	2027-01-20
9080	2	2026-09-01	2027-01-20
9081	1	2026-09-01	2027-01-20
9082	2	2026-09-01	2027-01-20
9083	1	2026-09-01	2027-01-20
9084	2	2026-09-01	2027-01-20
9085	1	2026-09-01	2027-01-20
9086	2	2026-09-01	2027-01-20
9087	1	2026-09-01	2027-01-20
9088	2	2026-09-01	2027-01-20
9089	1	2026-09-01	2027-01-20
9090	2	2026-09-01	2027-01-20
9091	1	2026-09-01	2027-01-20
9092	2	2026-09-01	2027-01-20
9093	1	2026-09-01	2027-01-20
9094	2	2026-09-01	2027-01-20
9095	1	2026-09-01	2027-01-20
9096	2	2026-09-01	2027-01-20
9097	1	2026-09-01	2027-01-20
9098	2	2026-09-01	2027-01-20
9099	1	2026-09-01	2027-01-20
9100	2	2026-09-01	2027-01-20
9101	1	2026-09-01	2027-01-20
9102	2	2026-09-01	2027-01-20
9103	1	2026-09-01	2027-01-20
9104	2	2026-09-01	2027-01-20
9105	1	2026-09-01	2027-01-20
9106	2	2026-09-01	2027-01-20
9107	1	2026-09-01	2027-01-20
9108	2	2026-09-01	2027-01-20
9109	1	2026-09-01	2027-01-20
9110	2	2026-09-01	2027-01-20
9111	1	2026-09-01	2027-01-20
9112	2	2026-09-01	2027-01-20
9113	1	2026-09-01	2027-01-20
9114	2	2026-09-01	2027-01-20
9115	1	2026-09-01	2027-01-20
9116	2	2026-09-01	2027-01-20
9117	1	2026-09-01	2027-01-20
9118	2	2026-09-01	2027-01-20
9119	1	2026-09-01	2027-01-20
9120	2	2026-09-01	2027-01-20
9121	1	2026-09-01	2027-01-20
9122	2	2026-09-01	2027-01-20
9123	1	2026-09-01	2027-01-20
9124	2	2026-09-01	2027-01-20
9125	1	2026-09-01	2027-01-20
9126	2	2026-09-01	2027-01-20
9127	1	2026-09-01	2027-01-20
9128	2	2026-09-01	2027-01-20
9129	1	2026-09-01	2027-01-20
9130	2	2026-09-01	2027-01-20
9131	1	2026-09-01	2027-01-20
9132	2	2026-09-01	2027-01-20
9133	1	2026-09-01	2027-01-20
9134	2	2026-09-01	2027-01-20
9135	1	2026-09-01	2027-01-20
9136	2	2026-09-01	2027-01-20
9137	1	2026-09-01	2027-01-20
9138	2	2026-09-01	2027-01-20
9139	1	2026-09-01	2027-01-20
9140	2	2026-09-01	2027-01-20
9141	1	2026-09-01	2027-01-20
9142	2	2026-09-01	2027-01-20
9143	1	2026-09-01	2027-01-20
9144	2	2026-09-01	2027-01-20
9145	1	2026-09-01	2027-01-20
9146	2	2026-09-01	2027-01-20
9147	1	2026-09-01	2027-01-20
9148	2	2026-09-01	2027-01-20
9149	1	2026-09-01	2027-01-20
9150	2	2026-09-01	2027-01-20
9151	1	2026-09-01	2027-01-20
9152	2	2026-09-01	2027-01-20
9153	1	2026-09-01	2027-01-20
9154	2	2026-09-01	2027-01-20
9155	1	2026-09-01	2027-01-20
9156	2	2026-09-01	2027-01-20
9157	1	2026-09-01	2027-01-20
9158	2	2026-09-01	2027-01-20
9159	1	2026-09-01	2027-01-20
9160	2	2026-09-01	2027-01-20
9161	1	2026-09-01	2027-01-20
9162	2	2026-09-01	2027-01-20
9163	1	2026-09-01	2027-01-20
9164	2	2026-09-01	2027-01-20
9165	1	2026-09-01	2027-01-20
9166	2	2026-09-01	2027-01-20
9167	1	2026-09-01	2027-01-20
9168	2	2026-09-01	2027-01-20
9169	1	2026-09-01	2027-01-20
9170	2	2026-09-01	2027-01-20
9171	1	2026-09-01	2027-01-20
9172	2	2026-09-01	2027-01-20
9173	1	2026-09-01	2027-01-20
9174	2	2026-09-01	2027-01-20
9175	1	2026-09-01	2027-01-20
9176	2	2026-09-01	2027-01-20
9177	1	2026-09-01	2027-01-20
9178	2	2026-09-01	2027-01-20
9179	1	2026-09-01	2027-01-20
9180	2	2026-09-01	2027-01-20
9181	1	2026-09-01	2027-01-20
9182	2	2026-09-01	2027-01-20
9183	1	2026-09-01	2027-01-20
9184	2	2026-09-01	2027-01-20
9185	1	2026-09-01	2027-01-20
9186	2	2026-09-01	2027-01-20
9187	1	2026-09-01	2027-01-20
9188	2	2026-09-01	2027-01-20
9189	1	2026-09-01	2027-01-20
9190	2	2026-09-01	2027-01-20
9191	1	2026-09-01	2027-01-20
9192	2	2026-09-01	2027-01-20
9193	1	2026-09-01	2027-01-20
9194	2	2026-09-01	2027-01-20
9195	1	2026-09-01	2027-01-20
9196	2	2026-09-01	2027-01-20
9197	1	2026-09-01	2027-01-20
9198	2	2026-09-01	2027-01-20
9199	1	2026-09-01	2027-01-20
9200	2	2026-09-01	2027-01-20
9201	1	2026-09-01	2027-01-20
9202	2	2026-09-01	2027-01-20
9203	1	2026-09-01	2027-01-20
9204	2	2026-09-01	2027-01-20
9205	1	2026-09-01	2027-01-20
9206	2	2026-09-01	2027-01-20
9207	1	2026-09-01	2027-01-20
9208	2	2026-09-01	2027-01-20
9209	1	2026-09-01	2027-01-20
9210	2	2026-09-01	2027-01-20
9211	1	2026-09-01	2027-01-20
9212	2	2026-09-01	2027-01-20
9213	1	2026-09-01	2027-01-20
9214	2	2026-09-01	2027-01-20
9215	1	2026-09-01	2027-01-20
9216	2	2026-09-01	2027-01-20
9217	1	2026-09-01	2027-01-20
9218	2	2026-09-01	2027-01-20
9219	1	2026-09-01	2027-01-20
9220	2	2026-09-01	2027-01-20
9221	1	2026-09-01	2027-01-20
9222	2	2026-09-01	2027-01-20
9223	1	2026-09-01	2027-01-20
9224	2	2026-09-01	2027-01-20
9225	1	2026-09-01	2027-01-20
9226	2	2026-09-01	2027-01-20
9227	1	2026-09-01	2027-01-20
9228	2	2026-09-01	2027-01-20
9229	1	2026-09-01	2027-01-20
9230	2	2026-09-01	2027-01-20
9231	1	2026-09-01	2027-01-20
9232	2	2026-09-01	2027-01-20
9233	1	2026-09-01	2027-01-20
9234	2	2026-09-01	2027-01-20
9235	1	2026-09-01	2027-01-20
9236	2	2026-09-01	2027-01-20
9237	1	2026-09-01	2027-01-20
9238	2	2026-09-01	2027-01-20
9239	1	2026-09-01	2027-01-20
9240	2	2026-09-01	2027-01-20
9241	1	2026-09-01	2027-01-20
9242	2	2026-09-01	2027-01-20
9243	1	2026-09-01	2027-01-20
9244	2	2026-09-01	2027-01-20
9245	1	2026-09-01	2027-01-20
9246	2	2026-09-01	2027-01-20
9247	1	2026-09-01	2027-01-20
9248	2	2026-09-01	2027-01-20
9249	1	2026-09-01	2027-01-20
9250	2	2026-09-01	2027-01-20
9251	1	2026-09-01	2027-01-20
9252	2	2026-09-01	2027-01-20
9253	1	2026-09-01	2027-01-20
9254	2	2026-09-01	2027-01-20
9255	1	2026-09-01	2027-01-20
9256	2	2026-09-01	2027-01-20
9257	1	2026-09-01	2027-01-20
9258	2	2026-09-01	2027-01-20
9259	1	2026-09-01	2027-01-20
9260	2	2026-09-01	2027-01-20
9261	1	2026-09-01	2027-01-20
9262	2	2026-09-01	2027-01-20
9263	1	2026-09-01	2027-01-20
9264	2	2026-09-01	2027-01-20
9265	1	2026-09-01	2027-01-20
9266	2	2026-09-01	2027-01-20
9267	1	2026-09-01	2027-01-20
9268	2	2026-09-01	2027-01-20
9269	1	2026-09-01	2027-01-20
9270	2	2026-09-01	2027-01-20
9271	1	2026-09-01	2027-01-20
9272	2	2026-09-01	2027-01-20
9273	1	2026-09-01	2027-01-20
9274	2	2026-09-01	2027-01-20
9275	1	2026-09-01	2027-01-20
9276	2	2026-09-01	2027-01-20
9277	1	2026-09-01	2027-01-20
9278	2	2026-09-01	2027-01-20
9279	1	2026-09-01	2027-01-20
9280	2	2026-09-01	2027-01-20
9281	1	2026-09-01	2027-01-20
9282	2	2026-09-01	2027-01-20
9283	1	2026-09-01	2027-01-20
9284	2	2026-09-01	2027-01-20
9285	1	2026-09-01	2027-01-20
9286	2	2026-09-01	2027-01-20
9287	1	2026-09-01	2027-01-20
9288	2	2026-09-01	2027-01-20
9289	1	2026-09-01	2027-01-20
9290	2	2026-09-01	2027-01-20
9291	1	2026-09-01	2027-01-20
9292	2	2026-09-01	2027-01-20
9293	1	2026-09-01	2027-01-20
9294	2	2026-09-01	2027-01-20
9295	1	2026-09-01	2027-01-20
9296	2	2026-09-01	2027-01-20
9297	1	2026-09-01	2027-01-20
9298	2	2026-09-01	2027-01-20
9299	1	2026-09-01	2027-01-20
9300	2	2026-09-01	2027-01-20
9301	1	2026-09-01	2027-01-20
9302	2	2026-09-01	2027-01-20
9303	1	2026-09-01	2027-01-20
9304	2	2026-09-01	2027-01-20
9305	1	2026-09-01	2027-01-20
9306	2	2026-09-01	2027-01-20
9307	1	2026-09-01	2027-01-20
9308	2	2026-09-01	2027-01-20
9309	1	2026-09-01	2027-01-20
9310	2	2026-09-01	2027-01-20
9311	1	2026-09-01	2027-01-20
9312	2	2026-09-01	2027-01-20
9313	1	2026-09-01	2027-01-20
9314	2	2026-09-01	2027-01-20
9315	1	2026-09-01	2027-01-20
9316	2	2026-09-01	2027-01-20
9317	1	2026-09-01	2027-01-20
9318	2	2026-09-01	2027-01-20
9319	1	2026-09-01	2027-01-20
9320	2	2026-09-01	2027-01-20
9321	1	2026-09-01	2027-01-20
9322	2	2026-09-01	2027-01-20
9323	1	2026-09-01	2027-01-20
9324	2	2026-09-01	2027-01-20
9325	1	2026-09-01	2027-01-20
9326	2	2026-09-01	2027-01-20
9327	1	2026-09-01	2027-01-20
9328	2	2026-09-01	2027-01-20
9329	1	2026-09-01	2027-01-20
9330	2	2026-09-01	2027-01-20
9331	1	2026-09-01	2027-01-20
9332	2	2026-09-01	2027-01-20
9333	1	2026-09-01	2027-01-20
9334	2	2026-09-01	2027-01-20
9335	1	2026-09-01	2027-01-20
9336	2	2026-09-01	2027-01-20
9337	1	2026-09-01	2027-01-20
9338	2	2026-09-01	2027-01-20
9339	1	2026-09-01	2027-01-20
9340	2	2026-09-01	2027-01-20
9341	1	2026-09-01	2027-01-20
9342	2	2026-09-01	2027-01-20
9343	1	2026-09-01	2027-01-20
9344	2	2026-09-01	2027-01-20
9345	1	2026-09-01	2027-01-20
9346	2	2026-09-01	2027-01-20
9347	1	2026-09-01	2027-01-20
9348	2	2026-09-01	2027-01-20
9349	1	2026-09-01	2027-01-20
9350	2	2026-09-01	2027-01-20
9351	1	2026-09-01	2027-01-20
9352	2	2026-09-01	2027-01-20
9353	1	2026-09-01	2027-01-20
9354	2	2026-09-01	2027-01-20
9355	1	2026-09-01	2027-01-20
9356	2	2026-09-01	2027-01-20
9357	1	2026-09-01	2027-01-20
9358	2	2026-09-01	2027-01-20
9359	1	2026-09-01	2027-01-20
9360	2	2026-09-01	2027-01-20
9361	1	2026-09-01	2027-01-20
9362	2	2026-09-01	2027-01-20
9363	1	2026-09-01	2027-01-20
9364	2	2026-09-01	2027-01-20
9365	1	2026-09-01	2027-01-20
9366	2	2026-09-01	2027-01-20
9367	1	2026-09-01	2027-01-20
9368	2	2026-09-01	2027-01-20
9369	1	2026-09-01	2027-01-20
9370	2	2026-09-01	2027-01-20
9371	1	2026-09-01	2027-01-20
9372	2	2026-09-01	2027-01-20
9373	1	2026-09-01	2027-01-20
9374	2	2026-09-01	2027-01-20
9375	1	2026-09-01	2027-01-20
9376	2	2026-09-01	2027-01-20
9377	1	2026-09-01	2027-01-20
9378	2	2026-09-01	2027-01-20
9379	1	2026-09-01	2027-01-20
9380	2	2026-09-01	2027-01-20
9381	1	2026-09-01	2027-01-20
9382	2	2026-09-01	2027-01-20
9383	1	2026-09-01	2027-01-20
9384	2	2026-09-01	2027-01-20
9385	1	2026-09-01	2027-01-20
9386	2	2026-09-01	2027-01-20
9387	1	2026-09-01	2027-01-20
9388	2	2026-09-01	2027-01-20
9389	1	2026-09-01	2027-01-20
9390	2	2026-09-01	2027-01-20
9391	1	2026-09-01	2027-01-20
9392	2	2026-09-01	2027-01-20
9393	1	2026-09-01	2027-01-20
9394	2	2026-09-01	2027-01-20
9395	1	2026-09-01	2027-01-20
9396	2	2026-09-01	2027-01-20
9397	1	2026-09-01	2027-01-20
9398	2	2026-09-01	2027-01-20
9399	1	2026-09-01	2027-01-20
9400	2	2026-09-01	2027-01-20
9401	1	2026-09-01	2027-01-20
9402	2	2026-09-01	2027-01-20
9403	1	2026-09-01	2027-01-20
9404	2	2026-09-01	2027-01-20
9405	1	2026-09-01	2027-01-20
9406	2	2026-09-01	2027-01-20
9407	1	2026-09-01	2027-01-20
9408	2	2026-09-01	2027-01-20
9409	1	2026-09-01	2027-01-20
9410	2	2026-09-01	2027-01-20
9411	1	2026-09-01	2027-01-20
9412	2	2026-09-01	2027-01-20
9413	1	2026-09-01	2027-01-20
9414	2	2026-09-01	2027-01-20
9415	1	2026-09-01	2027-01-20
9416	2	2026-09-01	2027-01-20
9417	1	2026-09-01	2027-01-20
9418	2	2026-09-01	2027-01-20
9419	1	2026-09-01	2027-01-20
9420	2	2026-09-01	2027-01-20
9421	1	2026-09-01	2027-01-20
9422	2	2026-09-01	2027-01-20
9423	1	2026-09-01	2027-01-20
9424	2	2026-09-01	2027-01-20
9425	1	2026-09-01	2027-01-20
9426	2	2026-09-01	2027-01-20
9427	1	2026-09-01	2027-01-20
9428	2	2026-09-01	2027-01-20
9429	1	2026-09-01	2027-01-20
9430	2	2026-09-01	2027-01-20
9431	1	2026-09-01	2027-01-20
9432	2	2026-09-01	2027-01-20
9433	1	2026-09-01	2027-01-20
9434	2	2026-09-01	2027-01-20
9435	1	2026-09-01	2027-01-20
9436	2	2026-09-01	2027-01-20
9437	1	2026-09-01	2027-01-20
9438	2	2026-09-01	2027-01-20
9439	1	2026-09-01	2027-01-20
9440	2	2026-09-01	2027-01-20
9441	1	2026-09-01	2027-01-20
9442	2	2026-09-01	2027-01-20
9443	1	2026-09-01	2027-01-20
9444	2	2026-09-01	2027-01-20
9445	1	2026-09-01	2027-01-20
9446	2	2026-09-01	2027-01-20
9447	1	2026-09-01	2027-01-20
9448	2	2026-09-01	2027-01-20
9449	1	2026-09-01	2027-01-20
9450	2	2026-09-01	2027-01-20
9451	1	2026-09-01	2027-01-20
9452	2	2026-09-01	2027-01-20
9453	1	2026-09-01	2027-01-20
9454	2	2026-09-01	2027-01-20
9455	1	2026-09-01	2027-01-20
9456	2	2026-09-01	2027-01-20
9457	1	2026-09-01	2027-01-20
9458	2	2026-09-01	2027-01-20
9459	1	2026-09-01	2027-01-20
9460	2	2026-09-01	2027-01-20
9461	1	2026-09-01	2027-01-20
9462	2	2026-09-01	2027-01-20
9463	1	2026-09-01	2027-01-20
9464	2	2026-09-01	2027-01-20
9465	1	2026-09-01	2027-01-20
9466	2	2026-09-01	2027-01-20
9467	1	2026-09-01	2027-01-20
9468	2	2026-09-01	2027-01-20
9469	1	2026-09-01	2027-01-20
9470	2	2026-09-01	2027-01-20
9471	1	2026-09-01	2027-01-20
9472	2	2026-09-01	2027-01-20
9473	1	2026-09-01	2027-01-20
9474	2	2026-09-01	2027-01-20
9475	1	2026-09-01	2027-01-20
9476	2	2026-09-01	2027-01-20
9477	1	2026-09-01	2027-01-20
9478	2	2026-09-01	2027-01-20
9479	1	2026-09-01	2027-01-20
9480	2	2026-09-01	2027-01-20
9481	1	2026-09-01	2027-01-20
9482	2	2026-09-01	2027-01-20
9483	1	2026-09-01	2027-01-20
9484	2	2026-09-01	2027-01-20
9485	1	2026-09-01	2027-01-20
9486	2	2026-09-01	2027-01-20
9487	1	2026-09-01	2027-01-20
9488	2	2026-09-01	2027-01-20
9489	1	2026-09-01	2027-01-20
9490	2	2026-09-01	2027-01-20
9491	1	2026-09-01	2027-01-20
9492	2	2026-09-01	2027-01-20
9493	1	2026-09-01	2027-01-20
9494	2	2026-09-01	2027-01-20
9495	1	2026-09-01	2027-01-20
9496	2	2026-09-01	2027-01-20
9497	1	2026-09-01	2027-01-20
9498	2	2026-09-01	2027-01-20
9499	1	2026-09-01	2027-01-20
9500	2	2026-09-01	2027-01-20
9501	1	2026-09-01	2027-01-20
9502	2	2026-09-01	2027-01-20
9503	1	2026-09-01	2027-01-20
9504	2	2026-09-01	2027-01-20
9505	1	2026-09-01	2027-01-20
9506	2	2026-09-01	2027-01-20
9507	1	2026-09-01	2027-01-20
9508	2	2026-09-01	2027-01-20
9509	1	2026-09-01	2027-01-20
9510	2	2026-09-01	2027-01-20
9511	1	2026-09-01	2027-01-20
9512	2	2026-09-01	2027-01-20
9513	1	2026-09-01	2027-01-20
9514	2	2026-09-01	2027-01-20
9515	1	2026-09-01	2027-01-20
9516	2	2026-09-01	2027-01-20
9517	1	2026-09-01	2027-01-20
9518	2	2026-09-01	2027-01-20
9519	1	2026-09-01	2027-01-20
9520	2	2026-09-01	2027-01-20
9521	1	2026-09-01	2027-01-20
9522	2	2026-09-01	2027-01-20
9523	1	2026-09-01	2027-01-20
9524	2	2026-09-01	2027-01-20
9525	1	2026-09-01	2027-01-20
9526	2	2026-09-01	2027-01-20
9527	1	2026-09-01	2027-01-20
9528	2	2026-09-01	2027-01-20
9529	1	2026-09-01	2027-01-20
9530	2	2026-09-01	2027-01-20
9531	1	2026-09-01	2027-01-20
9532	2	2026-09-01	2027-01-20
9533	1	2026-09-01	2027-01-20
9534	2	2026-09-01	2027-01-20
9535	1	2026-09-01	2027-01-20
9536	2	2026-09-01	2027-01-20
9537	1	2026-09-01	2027-01-20
9538	2	2026-09-01	2027-01-20
9539	1	2026-09-01	2027-01-20
9540	2	2026-09-01	2027-01-20
9541	1	2026-09-01	2027-01-20
9542	2	2026-09-01	2027-01-20
9543	1	2026-09-01	2027-01-20
9544	2	2026-09-01	2027-01-20
9545	1	2026-09-01	2027-01-20
9546	2	2026-09-01	2027-01-20
9547	1	2026-09-01	2027-01-20
9548	2	2026-09-01	2027-01-20
9549	1	2026-09-01	2027-01-20
9550	2	2026-09-01	2027-01-20
9551	1	2026-09-01	2027-01-20
9552	2	2026-09-01	2027-01-20
9553	1	2026-09-01	2027-01-20
9554	2	2026-09-01	2027-01-20
9555	1	2026-09-01	2027-01-20
9556	2	2026-09-01	2027-01-20
9557	1	2026-09-01	2027-01-20
9558	2	2026-09-01	2027-01-20
9559	1	2026-09-01	2027-01-20
9560	2	2026-09-01	2027-01-20
9561	1	2026-09-01	2027-01-20
9562	2	2026-09-01	2027-01-20
9563	1	2026-09-01	2027-01-20
9564	2	2026-09-01	2027-01-20
9565	1	2026-09-01	2027-01-20
9566	2	2026-09-01	2027-01-20
9567	1	2026-09-01	2027-01-20
9568	2	2026-09-01	2027-01-20
9569	1	2026-09-01	2027-01-20
9570	2	2026-09-01	2027-01-20
9571	1	2026-09-01	2027-01-20
9572	2	2026-09-01	2027-01-20
9573	1	2026-09-01	2027-01-20
9574	2	2026-09-01	2027-01-20
9575	1	2026-09-01	2027-01-20
9576	2	2026-09-01	2027-01-20
9577	1	2026-09-01	2027-01-20
9578	2	2026-09-01	2027-01-20
9579	1	2026-09-01	2027-01-20
9580	2	2026-09-01	2027-01-20
9581	1	2026-09-01	2027-01-20
9582	2	2026-09-01	2027-01-20
9583	1	2026-09-01	2027-01-20
9584	2	2026-09-01	2027-01-20
9585	1	2026-09-01	2027-01-20
9586	2	2026-09-01	2027-01-20
9587	1	2026-09-01	2027-01-20
9588	2	2026-09-01	2027-01-20
9589	1	2026-09-01	2027-01-20
9590	2	2026-09-01	2027-01-20
9591	1	2026-09-01	2027-01-20
9592	2	2026-09-01	2027-01-20
9593	1	2026-09-01	2027-01-20
9594	2	2026-09-01	2027-01-20
9595	1	2026-09-01	2027-01-20
9596	2	2026-09-01	2027-01-20
9597	1	2026-09-01	2027-01-20
9598	2	2026-09-01	2027-01-20
9599	1	2026-09-01	2027-01-20
9600	2	2026-09-01	2027-01-20
9601	1	2026-09-01	2027-01-20
9602	2	2026-09-01	2027-01-20
9603	1	2026-09-01	2027-01-20
9604	2	2026-09-01	2027-01-20
9605	1	2026-09-01	2027-01-20
9606	2	2026-09-01	2027-01-20
9607	1	2026-09-01	2027-01-20
9608	2	2026-09-01	2027-01-20
9609	1	2026-09-01	2027-01-20
9610	2	2026-09-01	2027-01-20
9611	1	2026-09-01	2027-01-20
9612	2	2026-09-01	2027-01-20
9613	1	2026-09-01	2027-01-20
9614	2	2026-09-01	2027-01-20
9615	1	2026-09-01	2027-01-20
9616	2	2026-09-01	2027-01-20
9617	1	2026-09-01	2027-01-20
9618	2	2026-09-01	2027-01-20
9619	1	2026-09-01	2027-01-20
9620	2	2026-09-01	2027-01-20
9621	1	2026-09-01	2027-01-20
9622	2	2026-09-01	2027-01-20
9623	1	2026-09-01	2027-01-20
9624	2	2026-09-01	2027-01-20
9625	1	2026-09-01	2027-01-20
9626	2	2026-09-01	2027-01-20
9627	1	2026-09-01	2027-01-20
9628	2	2026-09-01	2027-01-20
9629	1	2026-09-01	2027-01-20
9630	2	2026-09-01	2027-01-20
9631	1	2026-09-01	2027-01-20
9632	2	2026-09-01	2027-01-20
9633	1	2026-09-01	2027-01-20
9634	2	2026-09-01	2027-01-20
9635	1	2026-09-01	2027-01-20
9636	2	2026-09-01	2027-01-20
9637	1	2026-09-01	2027-01-20
9638	2	2026-09-01	2027-01-20
9639	1	2026-09-01	2027-01-20
9640	2	2026-09-01	2027-01-20
9641	1	2026-09-01	2027-01-20
9642	2	2026-09-01	2027-01-20
9643	1	2026-09-01	2027-01-20
9644	2	2026-09-01	2027-01-20
9645	1	2026-09-01	2027-01-20
9646	2	2026-09-01	2027-01-20
9647	1	2026-09-01	2027-01-20
9648	2	2026-09-01	2027-01-20
9649	1	2026-09-01	2027-01-20
9650	2	2026-09-01	2027-01-20
9651	1	2026-09-01	2027-01-20
9652	2	2026-09-01	2027-01-20
9653	1	2026-09-01	2027-01-20
9654	2	2026-09-01	2027-01-20
9655	1	2026-09-01	2027-01-20
9656	2	2026-09-01	2027-01-20
9657	1	2026-09-01	2027-01-20
9658	2	2026-09-01	2027-01-20
9659	1	2026-09-01	2027-01-20
9660	2	2026-09-01	2027-01-20
9661	1	2026-09-01	2027-01-20
9662	2	2026-09-01	2027-01-20
9663	1	2026-09-01	2027-01-20
9664	2	2026-09-01	2027-01-20
9665	1	2026-09-01	2027-01-20
9666	2	2026-09-01	2027-01-20
9667	1	2026-09-01	2027-01-20
9668	2	2026-09-01	2027-01-20
9669	1	2026-09-01	2027-01-20
9670	2	2026-09-01	2027-01-20
9671	1	2026-09-01	2027-01-20
9672	2	2026-09-01	2027-01-20
9673	1	2026-09-01	2027-01-20
9674	2	2026-09-01	2027-01-20
9675	1	2026-09-01	2027-01-20
9676	2	2026-09-01	2027-01-20
9677	1	2026-09-01	2027-01-20
9678	2	2026-09-01	2027-01-20
9679	1	2026-09-01	2027-01-20
9680	2	2026-09-01	2027-01-20
9681	1	2026-09-01	2027-01-20
9682	2	2026-09-01	2027-01-20
9683	1	2026-09-01	2027-01-20
9684	2	2026-09-01	2027-01-20
9685	1	2026-09-01	2027-01-20
9686	2	2026-09-01	2027-01-20
9687	1	2026-09-01	2027-01-20
9688	2	2026-09-01	2027-01-20
9689	1	2026-09-01	2027-01-20
9690	2	2026-09-01	2027-01-20
9691	1	2026-09-01	2027-01-20
9692	2	2026-09-01	2027-01-20
9693	1	2026-09-01	2027-01-20
9694	2	2026-09-01	2027-01-20
9695	1	2026-09-01	2027-01-20
9696	2	2026-09-01	2027-01-20
9697	1	2026-09-01	2027-01-20
9698	2	2026-09-01	2027-01-20
9699	1	2026-09-01	2027-01-20
9700	2	2026-09-01	2027-01-20
9701	1	2026-09-01	2027-01-20
9702	2	2026-09-01	2027-01-20
9703	1	2026-09-01	2027-01-20
9704	2	2026-09-01	2027-01-20
9705	1	2026-09-01	2027-01-20
9706	2	2026-09-01	2027-01-20
9707	1	2026-09-01	2027-01-20
9708	2	2026-09-01	2027-01-20
9709	1	2026-09-01	2027-01-20
9710	2	2026-09-01	2027-01-20
9711	1	2026-09-01	2027-01-20
9712	2	2026-09-01	2027-01-20
9713	1	2026-09-01	2027-01-20
9714	2	2026-09-01	2027-01-20
9715	1	2026-09-01	2027-01-20
9716	2	2026-09-01	2027-01-20
9717	1	2026-09-01	2027-01-20
9718	2	2026-09-01	2027-01-20
9719	1	2026-09-01	2027-01-20
9720	2	2026-09-01	2027-01-20
9721	1	2026-09-01	2027-01-20
9722	2	2026-09-01	2027-01-20
9723	1	2026-09-01	2027-01-20
9724	2	2026-09-01	2027-01-20
9725	1	2026-09-01	2027-01-20
9726	2	2026-09-01	2027-01-20
9727	1	2026-09-01	2027-01-20
9728	2	2026-09-01	2027-01-20
9729	1	2026-09-01	2027-01-20
9730	2	2026-09-01	2027-01-20
9731	1	2026-09-01	2027-01-20
9732	2	2026-09-01	2027-01-20
9733	1	2026-09-01	2027-01-20
9734	2	2026-09-01	2027-01-20
9735	1	2026-09-01	2027-01-20
9736	2	2026-09-01	2027-01-20
9737	1	2026-09-01	2027-01-20
9738	2	2026-09-01	2027-01-20
9739	1	2026-09-01	2027-01-20
9740	2	2026-09-01	2027-01-20
9741	1	2026-09-01	2027-01-20
9742	2	2026-09-01	2027-01-20
9743	1	2026-09-01	2027-01-20
9744	2	2026-09-01	2027-01-20
9745	1	2026-09-01	2027-01-20
9746	2	2026-09-01	2027-01-20
9747	1	2026-09-01	2027-01-20
9748	2	2026-09-01	2027-01-20
9749	1	2026-09-01	2027-01-20
9750	2	2026-09-01	2027-01-20
9751	1	2026-09-01	2027-01-20
9752	2	2026-09-01	2027-01-20
9753	1	2026-09-01	2027-01-20
9754	2	2026-09-01	2027-01-20
9755	1	2026-09-01	2027-01-20
9756	2	2026-09-01	2027-01-20
9757	1	2026-09-01	2027-01-20
9758	2	2026-09-01	2027-01-20
9759	1	2026-09-01	2027-01-20
9760	2	2026-09-01	2027-01-20
9761	1	2026-09-01	2027-01-20
9762	2	2026-09-01	2027-01-20
9763	1	2026-09-01	2027-01-20
9764	2	2026-09-01	2027-01-20
9765	1	2026-09-01	2027-01-20
9766	2	2026-09-01	2027-01-20
9767	1	2026-09-01	2027-01-20
9768	2	2026-09-01	2027-01-20
9769	1	2026-09-01	2027-01-20
9770	2	2026-09-01	2027-01-20
9771	1	2026-09-01	2027-01-20
9772	2	2026-09-01	2027-01-20
9773	1	2026-09-01	2027-01-20
9774	2	2026-09-01	2027-01-20
9775	1	2026-09-01	2027-01-20
9776	2	2026-09-01	2027-01-20
9777	1	2026-09-01	2027-01-20
9778	2	2026-09-01	2027-01-20
9779	1	2026-09-01	2027-01-20
9780	2	2026-09-01	2027-01-20
9781	1	2026-09-01	2027-01-20
9782	2	2026-09-01	2027-01-20
9783	1	2026-09-01	2027-01-20
9784	2	2026-09-01	2027-01-20
9785	1	2026-09-01	2027-01-20
9786	2	2026-09-01	2027-01-20
9787	1	2026-09-01	2027-01-20
9788	2	2026-09-01	2027-01-20
9789	1	2026-09-01	2027-01-20
9790	2	2026-09-01	2027-01-20
9791	1	2026-09-01	2027-01-20
9792	2	2026-09-01	2027-01-20
9793	1	2026-09-01	2027-01-20
9794	2	2026-09-01	2027-01-20
9795	1	2026-09-01	2027-01-20
9796	2	2026-09-01	2027-01-20
9797	1	2026-09-01	2027-01-20
9798	2	2026-09-01	2027-01-20
9799	1	2026-09-01	2027-01-20
9800	2	2026-09-01	2027-01-20
9801	1	2026-09-01	2027-01-20
9802	2	2026-09-01	2027-01-20
9803	1	2026-09-01	2027-01-20
9804	2	2026-09-01	2027-01-20
9805	1	2026-09-01	2027-01-20
9806	2	2026-09-01	2027-01-20
9807	1	2026-09-01	2027-01-20
9808	2	2026-09-01	2027-01-20
9809	1	2026-09-01	2027-01-20
9810	2	2026-09-01	2027-01-20
9811	1	2026-09-01	2027-01-20
9812	2	2026-09-01	2027-01-20
9813	1	2026-09-01	2027-01-20
9814	2	2026-09-01	2027-01-20
9815	1	2026-09-01	2027-01-20
9816	2	2026-09-01	2027-01-20
9817	1	2026-09-01	2027-01-20
9818	2	2026-09-01	2027-01-20
9819	1	2026-09-01	2027-01-20
9820	2	2026-09-01	2027-01-20
9821	1	2026-09-01	2027-01-20
9822	2	2026-09-01	2027-01-20
9823	1	2026-09-01	2027-01-20
9824	2	2026-09-01	2027-01-20
9825	1	2026-09-01	2027-01-20
9826	2	2026-09-01	2027-01-20
9827	1	2026-09-01	2027-01-20
9828	2	2026-09-01	2027-01-20
9829	1	2026-09-01	2027-01-20
9830	2	2026-09-01	2027-01-20
9831	1	2026-09-01	2027-01-20
9832	2	2026-09-01	2027-01-20
9833	1	2026-09-01	2027-01-20
9834	2	2026-09-01	2027-01-20
9835	1	2026-09-01	2027-01-20
9836	2	2026-09-01	2027-01-20
9837	1	2026-09-01	2027-01-20
9838	2	2026-09-01	2027-01-20
9839	1	2026-09-01	2027-01-20
9840	2	2026-09-01	2027-01-20
9841	1	2026-09-01	2027-01-20
9842	2	2026-09-01	2027-01-20
9843	1	2026-09-01	2027-01-20
9844	2	2026-09-01	2027-01-20
9845	1	2026-09-01	2027-01-20
9846	2	2026-09-01	2027-01-20
9847	1	2026-09-01	2027-01-20
9848	2	2026-09-01	2027-01-20
9849	1	2026-09-01	2027-01-20
9850	2	2026-09-01	2027-01-20
9851	1	2026-09-01	2027-01-20
9852	2	2026-09-01	2027-01-20
9853	1	2026-09-01	2027-01-20
9854	2	2026-09-01	2027-01-20
9855	1	2026-09-01	2027-01-20
9856	2	2026-09-01	2027-01-20
9857	1	2026-09-01	2027-01-20
9858	2	2026-09-01	2027-01-20
9859	1	2026-09-01	2027-01-20
9860	2	2026-09-01	2027-01-20
9861	1	2026-09-01	2027-01-20
9862	2	2026-09-01	2027-01-20
9863	1	2026-09-01	2027-01-20
9864	2	2026-09-01	2027-01-20
9865	1	2026-09-01	2027-01-20
9866	2	2026-09-01	2027-01-20
9867	1	2026-09-01	2027-01-20
9868	2	2026-09-01	2027-01-20
9869	1	2026-09-01	2027-01-20
9870	2	2026-09-01	2027-01-20
9871	1	2026-09-01	2027-01-20
9872	2	2026-09-01	2027-01-20
9873	1	2026-09-01	2027-01-20
9874	2	2026-09-01	2027-01-20
9875	1	2026-09-01	2027-01-20
9876	2	2026-09-01	2027-01-20
9877	1	2026-09-01	2027-01-20
9878	2	2026-09-01	2027-01-20
9879	1	2026-09-01	2027-01-20
9880	2	2026-09-01	2027-01-20
9881	1	2026-09-01	2027-01-20
9882	2	2026-09-01	2027-01-20
9883	1	2026-09-01	2027-01-20
9884	2	2026-09-01	2027-01-20
9885	1	2026-09-01	2027-01-20
9886	2	2026-09-01	2027-01-20
9887	1	2026-09-01	2027-01-20
9888	2	2026-09-01	2027-01-20
9889	1	2026-09-01	2027-01-20
9890	2	2026-09-01	2027-01-20
9891	1	2026-09-01	2027-01-20
9892	2	2026-09-01	2027-01-20
9893	1	2026-09-01	2027-01-20
9894	2	2026-09-01	2027-01-20
9895	1	2026-09-01	2027-01-20
9896	2	2026-09-01	2027-01-20
9897	1	2026-09-01	2027-01-20
9898	2	2026-09-01	2027-01-20
9899	1	2026-09-01	2027-01-20
9900	2	2026-09-01	2027-01-20
9901	1	2026-09-01	2027-01-20
9902	2	2026-09-01	2027-01-20
9903	1	2026-09-01	2027-01-20
9904	2	2026-09-01	2027-01-20
9905	1	2026-09-01	2027-01-20
9906	2	2026-09-01	2027-01-20
9907	1	2026-09-01	2027-01-20
9908	2	2026-09-01	2027-01-20
9909	1	2026-09-01	2027-01-20
9910	2	2026-09-01	2027-01-20
9911	1	2026-09-01	2027-01-20
9912	2	2026-09-01	2027-01-20
9913	1	2026-09-01	2027-01-20
9914	2	2026-09-01	2027-01-20
9915	1	2026-09-01	2027-01-20
9916	2	2026-09-01	2027-01-20
9917	1	2026-09-01	2027-01-20
9918	2	2026-09-01	2027-01-20
9919	1	2026-09-01	2027-01-20
9920	2	2026-09-01	2027-01-20
9921	1	2026-09-01	2027-01-20
9922	2	2026-09-01	2027-01-20
9923	1	2026-09-01	2027-01-20
9924	2	2026-09-01	2027-01-20
9925	1	2026-09-01	2027-01-20
9926	2	2026-09-01	2027-01-20
9927	1	2026-09-01	2027-01-20
9928	2	2026-09-01	2027-01-20
9929	1	2026-09-01	2027-01-20
9930	2	2026-09-01	2027-01-20
9931	1	2026-09-01	2027-01-20
9932	2	2026-09-01	2027-01-20
9933	1	2026-09-01	2027-01-20
9934	2	2026-09-01	2027-01-20
9935	1	2026-09-01	2027-01-20
9936	2	2026-09-01	2027-01-20
9937	1	2026-09-01	2027-01-20
9938	2	2026-09-01	2027-01-20
9939	1	2026-09-01	2027-01-20
9940	2	2026-09-01	2027-01-20
9941	1	2026-09-01	2027-01-20
9942	2	2026-09-01	2027-01-20
9943	1	2026-09-01	2027-01-20
9944	2	2026-09-01	2027-01-20
9945	1	2026-09-01	2027-01-20
9946	2	2026-09-01	2027-01-20
9947	1	2026-09-01	2027-01-20
9948	2	2026-09-01	2027-01-20
9949	1	2026-09-01	2027-01-20
9950	2	2026-09-01	2027-01-20
9951	1	2026-09-01	2027-01-20
9952	2	2026-09-01	2027-01-20
9953	1	2026-09-01	2027-01-20
9954	2	2026-09-01	2027-01-20
9955	1	2026-09-01	2027-01-20
9956	2	2026-09-01	2027-01-20
9957	1	2026-09-01	2027-01-20
9958	2	2026-09-01	2027-01-20
9959	1	2026-09-01	2027-01-20
9960	2	2026-09-01	2027-01-20
9961	1	2026-09-01	2027-01-20
9962	2	2026-09-01	2027-01-20
9963	1	2026-09-01	2027-01-20
9964	2	2026-09-01	2027-01-20
9965	1	2026-09-01	2027-01-20
9966	2	2026-09-01	2027-01-20
9967	1	2026-09-01	2027-01-20
9968	2	2026-09-01	2027-01-20
9969	1	2026-09-01	2027-01-20
9970	2	2026-09-01	2027-01-20
9971	1	2026-09-01	2027-01-20
9972	2	2026-09-01	2027-01-20
9973	1	2026-09-01	2027-01-20
9974	2	2026-09-01	2027-01-20
9975	1	2026-09-01	2027-01-20
9976	2	2026-09-01	2027-01-20
9977	1	2026-09-01	2027-01-20
9978	2	2026-09-01	2027-01-20
9979	1	2026-09-01	2027-01-20
9980	2	2026-09-01	2027-01-20
9981	1	2026-09-01	2027-01-20
9982	2	2026-09-01	2027-01-20
9983	1	2026-09-01	2027-01-20
9984	2	2026-09-01	2027-01-20
9985	1	2026-09-01	2027-01-20
9986	2	2026-09-01	2027-01-20
9987	1	2026-09-01	2027-01-20
9988	2	2026-09-01	2027-01-20
9989	1	2026-09-01	2027-01-20
9990	2	2026-09-01	2027-01-20
9991	1	2026-09-01	2027-01-20
9992	2	2026-09-01	2027-01-20
9993	1	2026-09-01	2027-01-20
9994	2	2026-09-01	2027-01-20
9995	1	2026-09-01	2027-01-20
9996	2	2026-09-01	2027-01-20
9997	1	2026-09-01	2027-01-20
9998	2	2026-09-01	2027-01-20
9999	1	2026-09-01	2027-01-20
10000	2	2026-09-01	2027-01-20
\.


--
-- TOC entry 5450 (class 0 OID 19521)
-- Dependencies: 258
-- Data for Name: semester_trigger_test; Type: TABLE DATA; Schema: stg; Owner: postgres
--

COPY stg.semester_trigger_test (test_id, semester_number, start_date, end_date) FROM stdin;
1	1	2026-09-01	2027-01-20
2	2	2026-09-01	2027-01-20
3	1	2026-09-01	2027-01-20
4	2	2026-09-01	2027-01-20
5	1	2026-09-01	2027-01-20
6	2	2026-09-01	2027-01-20
7	1	2026-09-01	2027-01-20
8	2	2026-09-01	2027-01-20
9	1	2026-09-01	2027-01-20
10	2	2026-09-01	2027-01-20
11	1	2026-09-01	2027-01-20
12	2	2026-09-01	2027-01-20
13	1	2026-09-01	2027-01-20
14	2	2026-09-01	2027-01-20
15	1	2026-09-01	2027-01-20
16	2	2026-09-01	2027-01-20
17	1	2026-09-01	2027-01-20
18	2	2026-09-01	2027-01-20
19	1	2026-09-01	2027-01-20
20	2	2026-09-01	2027-01-20
21	1	2026-09-01	2027-01-20
22	2	2026-09-01	2027-01-20
23	1	2026-09-01	2027-01-20
24	2	2026-09-01	2027-01-20
25	1	2026-09-01	2027-01-20
26	2	2026-09-01	2027-01-20
27	1	2026-09-01	2027-01-20
28	2	2026-09-01	2027-01-20
29	1	2026-09-01	2027-01-20
30	2	2026-09-01	2027-01-20
31	1	2026-09-01	2027-01-20
32	2	2026-09-01	2027-01-20
33	1	2026-09-01	2027-01-20
34	2	2026-09-01	2027-01-20
35	1	2026-09-01	2027-01-20
36	2	2026-09-01	2027-01-20
37	1	2026-09-01	2027-01-20
38	2	2026-09-01	2027-01-20
39	1	2026-09-01	2027-01-20
40	2	2026-09-01	2027-01-20
41	1	2026-09-01	2027-01-20
42	2	2026-09-01	2027-01-20
43	1	2026-09-01	2027-01-20
44	2	2026-09-01	2027-01-20
45	1	2026-09-01	2027-01-20
46	2	2026-09-01	2027-01-20
47	1	2026-09-01	2027-01-20
48	2	2026-09-01	2027-01-20
49	1	2026-09-01	2027-01-20
50	2	2026-09-01	2027-01-20
51	1	2026-09-01	2027-01-20
52	2	2026-09-01	2027-01-20
53	1	2026-09-01	2027-01-20
54	2	2026-09-01	2027-01-20
55	1	2026-09-01	2027-01-20
56	2	2026-09-01	2027-01-20
57	1	2026-09-01	2027-01-20
58	2	2026-09-01	2027-01-20
59	1	2026-09-01	2027-01-20
60	2	2026-09-01	2027-01-20
61	1	2026-09-01	2027-01-20
62	2	2026-09-01	2027-01-20
63	1	2026-09-01	2027-01-20
64	2	2026-09-01	2027-01-20
65	1	2026-09-01	2027-01-20
66	2	2026-09-01	2027-01-20
67	1	2026-09-01	2027-01-20
68	2	2026-09-01	2027-01-20
69	1	2026-09-01	2027-01-20
70	2	2026-09-01	2027-01-20
71	1	2026-09-01	2027-01-20
72	2	2026-09-01	2027-01-20
73	1	2026-09-01	2027-01-20
74	2	2026-09-01	2027-01-20
75	1	2026-09-01	2027-01-20
76	2	2026-09-01	2027-01-20
77	1	2026-09-01	2027-01-20
78	2	2026-09-01	2027-01-20
79	1	2026-09-01	2027-01-20
80	2	2026-09-01	2027-01-20
81	1	2026-09-01	2027-01-20
82	2	2026-09-01	2027-01-20
83	1	2026-09-01	2027-01-20
84	2	2026-09-01	2027-01-20
85	1	2026-09-01	2027-01-20
86	2	2026-09-01	2027-01-20
87	1	2026-09-01	2027-01-20
88	2	2026-09-01	2027-01-20
89	1	2026-09-01	2027-01-20
90	2	2026-09-01	2027-01-20
91	1	2026-09-01	2027-01-20
92	2	2026-09-01	2027-01-20
93	1	2026-09-01	2027-01-20
94	2	2026-09-01	2027-01-20
95	1	2026-09-01	2027-01-20
96	2	2026-09-01	2027-01-20
97	1	2026-09-01	2027-01-20
98	2	2026-09-01	2027-01-20
99	1	2026-09-01	2027-01-20
100	2	2026-09-01	2027-01-20
101	1	2026-09-01	2027-01-20
102	2	2026-09-01	2027-01-20
103	1	2026-09-01	2027-01-20
104	2	2026-09-01	2027-01-20
105	1	2026-09-01	2027-01-20
106	2	2026-09-01	2027-01-20
107	1	2026-09-01	2027-01-20
108	2	2026-09-01	2027-01-20
109	1	2026-09-01	2027-01-20
110	2	2026-09-01	2027-01-20
111	1	2026-09-01	2027-01-20
112	2	2026-09-01	2027-01-20
113	1	2026-09-01	2027-01-20
114	2	2026-09-01	2027-01-20
115	1	2026-09-01	2027-01-20
116	2	2026-09-01	2027-01-20
117	1	2026-09-01	2027-01-20
118	2	2026-09-01	2027-01-20
119	1	2026-09-01	2027-01-20
120	2	2026-09-01	2027-01-20
121	1	2026-09-01	2027-01-20
122	2	2026-09-01	2027-01-20
123	1	2026-09-01	2027-01-20
124	2	2026-09-01	2027-01-20
125	1	2026-09-01	2027-01-20
126	2	2026-09-01	2027-01-20
127	1	2026-09-01	2027-01-20
128	2	2026-09-01	2027-01-20
129	1	2026-09-01	2027-01-20
130	2	2026-09-01	2027-01-20
131	1	2026-09-01	2027-01-20
132	2	2026-09-01	2027-01-20
133	1	2026-09-01	2027-01-20
134	2	2026-09-01	2027-01-20
135	1	2026-09-01	2027-01-20
136	2	2026-09-01	2027-01-20
137	1	2026-09-01	2027-01-20
138	2	2026-09-01	2027-01-20
139	1	2026-09-01	2027-01-20
140	2	2026-09-01	2027-01-20
141	1	2026-09-01	2027-01-20
142	2	2026-09-01	2027-01-20
143	1	2026-09-01	2027-01-20
144	2	2026-09-01	2027-01-20
145	1	2026-09-01	2027-01-20
146	2	2026-09-01	2027-01-20
147	1	2026-09-01	2027-01-20
148	2	2026-09-01	2027-01-20
149	1	2026-09-01	2027-01-20
150	2	2026-09-01	2027-01-20
151	1	2026-09-01	2027-01-20
152	2	2026-09-01	2027-01-20
153	1	2026-09-01	2027-01-20
154	2	2026-09-01	2027-01-20
155	1	2026-09-01	2027-01-20
156	2	2026-09-01	2027-01-20
157	1	2026-09-01	2027-01-20
158	2	2026-09-01	2027-01-20
159	1	2026-09-01	2027-01-20
160	2	2026-09-01	2027-01-20
161	1	2026-09-01	2027-01-20
162	2	2026-09-01	2027-01-20
163	1	2026-09-01	2027-01-20
164	2	2026-09-01	2027-01-20
165	1	2026-09-01	2027-01-20
166	2	2026-09-01	2027-01-20
167	1	2026-09-01	2027-01-20
168	2	2026-09-01	2027-01-20
169	1	2026-09-01	2027-01-20
170	2	2026-09-01	2027-01-20
171	1	2026-09-01	2027-01-20
172	2	2026-09-01	2027-01-20
173	1	2026-09-01	2027-01-20
174	2	2026-09-01	2027-01-20
175	1	2026-09-01	2027-01-20
176	2	2026-09-01	2027-01-20
177	1	2026-09-01	2027-01-20
178	2	2026-09-01	2027-01-20
179	1	2026-09-01	2027-01-20
180	2	2026-09-01	2027-01-20
181	1	2026-09-01	2027-01-20
182	2	2026-09-01	2027-01-20
183	1	2026-09-01	2027-01-20
184	2	2026-09-01	2027-01-20
185	1	2026-09-01	2027-01-20
186	2	2026-09-01	2027-01-20
187	1	2026-09-01	2027-01-20
188	2	2026-09-01	2027-01-20
189	1	2026-09-01	2027-01-20
190	2	2026-09-01	2027-01-20
191	1	2026-09-01	2027-01-20
192	2	2026-09-01	2027-01-20
193	1	2026-09-01	2027-01-20
194	2	2026-09-01	2027-01-20
195	1	2026-09-01	2027-01-20
196	2	2026-09-01	2027-01-20
197	1	2026-09-01	2027-01-20
198	2	2026-09-01	2027-01-20
199	1	2026-09-01	2027-01-20
200	2	2026-09-01	2027-01-20
201	1	2026-09-01	2027-01-20
202	2	2026-09-01	2027-01-20
203	1	2026-09-01	2027-01-20
204	2	2026-09-01	2027-01-20
205	1	2026-09-01	2027-01-20
206	2	2026-09-01	2027-01-20
207	1	2026-09-01	2027-01-20
208	2	2026-09-01	2027-01-20
209	1	2026-09-01	2027-01-20
210	2	2026-09-01	2027-01-20
211	1	2026-09-01	2027-01-20
212	2	2026-09-01	2027-01-20
213	1	2026-09-01	2027-01-20
214	2	2026-09-01	2027-01-20
215	1	2026-09-01	2027-01-20
216	2	2026-09-01	2027-01-20
217	1	2026-09-01	2027-01-20
218	2	2026-09-01	2027-01-20
219	1	2026-09-01	2027-01-20
220	2	2026-09-01	2027-01-20
221	1	2026-09-01	2027-01-20
222	2	2026-09-01	2027-01-20
223	1	2026-09-01	2027-01-20
224	2	2026-09-01	2027-01-20
225	1	2026-09-01	2027-01-20
226	2	2026-09-01	2027-01-20
227	1	2026-09-01	2027-01-20
228	2	2026-09-01	2027-01-20
229	1	2026-09-01	2027-01-20
230	2	2026-09-01	2027-01-20
231	1	2026-09-01	2027-01-20
232	2	2026-09-01	2027-01-20
233	1	2026-09-01	2027-01-20
234	2	2026-09-01	2027-01-20
235	1	2026-09-01	2027-01-20
236	2	2026-09-01	2027-01-20
237	1	2026-09-01	2027-01-20
238	2	2026-09-01	2027-01-20
239	1	2026-09-01	2027-01-20
240	2	2026-09-01	2027-01-20
241	1	2026-09-01	2027-01-20
242	2	2026-09-01	2027-01-20
243	1	2026-09-01	2027-01-20
244	2	2026-09-01	2027-01-20
245	1	2026-09-01	2027-01-20
246	2	2026-09-01	2027-01-20
247	1	2026-09-01	2027-01-20
248	2	2026-09-01	2027-01-20
249	1	2026-09-01	2027-01-20
250	2	2026-09-01	2027-01-20
251	1	2026-09-01	2027-01-20
252	2	2026-09-01	2027-01-20
253	1	2026-09-01	2027-01-20
254	2	2026-09-01	2027-01-20
255	1	2026-09-01	2027-01-20
256	2	2026-09-01	2027-01-20
257	1	2026-09-01	2027-01-20
258	2	2026-09-01	2027-01-20
259	1	2026-09-01	2027-01-20
260	2	2026-09-01	2027-01-20
261	1	2026-09-01	2027-01-20
262	2	2026-09-01	2027-01-20
263	1	2026-09-01	2027-01-20
264	2	2026-09-01	2027-01-20
265	1	2026-09-01	2027-01-20
266	2	2026-09-01	2027-01-20
267	1	2026-09-01	2027-01-20
268	2	2026-09-01	2027-01-20
269	1	2026-09-01	2027-01-20
270	2	2026-09-01	2027-01-20
271	1	2026-09-01	2027-01-20
272	2	2026-09-01	2027-01-20
273	1	2026-09-01	2027-01-20
274	2	2026-09-01	2027-01-20
275	1	2026-09-01	2027-01-20
276	2	2026-09-01	2027-01-20
277	1	2026-09-01	2027-01-20
278	2	2026-09-01	2027-01-20
279	1	2026-09-01	2027-01-20
280	2	2026-09-01	2027-01-20
281	1	2026-09-01	2027-01-20
282	2	2026-09-01	2027-01-20
283	1	2026-09-01	2027-01-20
284	2	2026-09-01	2027-01-20
285	1	2026-09-01	2027-01-20
286	2	2026-09-01	2027-01-20
287	1	2026-09-01	2027-01-20
288	2	2026-09-01	2027-01-20
289	1	2026-09-01	2027-01-20
290	2	2026-09-01	2027-01-20
291	1	2026-09-01	2027-01-20
292	2	2026-09-01	2027-01-20
293	1	2026-09-01	2027-01-20
294	2	2026-09-01	2027-01-20
295	1	2026-09-01	2027-01-20
296	2	2026-09-01	2027-01-20
297	1	2026-09-01	2027-01-20
298	2	2026-09-01	2027-01-20
299	1	2026-09-01	2027-01-20
300	2	2026-09-01	2027-01-20
301	1	2026-09-01	2027-01-20
302	2	2026-09-01	2027-01-20
303	1	2026-09-01	2027-01-20
304	2	2026-09-01	2027-01-20
305	1	2026-09-01	2027-01-20
306	2	2026-09-01	2027-01-20
307	1	2026-09-01	2027-01-20
308	2	2026-09-01	2027-01-20
309	1	2026-09-01	2027-01-20
310	2	2026-09-01	2027-01-20
311	1	2026-09-01	2027-01-20
312	2	2026-09-01	2027-01-20
313	1	2026-09-01	2027-01-20
314	2	2026-09-01	2027-01-20
315	1	2026-09-01	2027-01-20
316	2	2026-09-01	2027-01-20
317	1	2026-09-01	2027-01-20
318	2	2026-09-01	2027-01-20
319	1	2026-09-01	2027-01-20
320	2	2026-09-01	2027-01-20
321	1	2026-09-01	2027-01-20
322	2	2026-09-01	2027-01-20
323	1	2026-09-01	2027-01-20
324	2	2026-09-01	2027-01-20
325	1	2026-09-01	2027-01-20
326	2	2026-09-01	2027-01-20
327	1	2026-09-01	2027-01-20
328	2	2026-09-01	2027-01-20
329	1	2026-09-01	2027-01-20
330	2	2026-09-01	2027-01-20
331	1	2026-09-01	2027-01-20
332	2	2026-09-01	2027-01-20
333	1	2026-09-01	2027-01-20
334	2	2026-09-01	2027-01-20
335	1	2026-09-01	2027-01-20
336	2	2026-09-01	2027-01-20
337	1	2026-09-01	2027-01-20
338	2	2026-09-01	2027-01-20
339	1	2026-09-01	2027-01-20
340	2	2026-09-01	2027-01-20
341	1	2026-09-01	2027-01-20
342	2	2026-09-01	2027-01-20
343	1	2026-09-01	2027-01-20
344	2	2026-09-01	2027-01-20
345	1	2026-09-01	2027-01-20
346	2	2026-09-01	2027-01-20
347	1	2026-09-01	2027-01-20
348	2	2026-09-01	2027-01-20
349	1	2026-09-01	2027-01-20
350	2	2026-09-01	2027-01-20
351	1	2026-09-01	2027-01-20
352	2	2026-09-01	2027-01-20
353	1	2026-09-01	2027-01-20
354	2	2026-09-01	2027-01-20
355	1	2026-09-01	2027-01-20
356	2	2026-09-01	2027-01-20
357	1	2026-09-01	2027-01-20
358	2	2026-09-01	2027-01-20
359	1	2026-09-01	2027-01-20
360	2	2026-09-01	2027-01-20
361	1	2026-09-01	2027-01-20
362	2	2026-09-01	2027-01-20
363	1	2026-09-01	2027-01-20
364	2	2026-09-01	2027-01-20
365	1	2026-09-01	2027-01-20
366	2	2026-09-01	2027-01-20
367	1	2026-09-01	2027-01-20
368	2	2026-09-01	2027-01-20
369	1	2026-09-01	2027-01-20
370	2	2026-09-01	2027-01-20
371	1	2026-09-01	2027-01-20
372	2	2026-09-01	2027-01-20
373	1	2026-09-01	2027-01-20
374	2	2026-09-01	2027-01-20
375	1	2026-09-01	2027-01-20
376	2	2026-09-01	2027-01-20
377	1	2026-09-01	2027-01-20
378	2	2026-09-01	2027-01-20
379	1	2026-09-01	2027-01-20
380	2	2026-09-01	2027-01-20
381	1	2026-09-01	2027-01-20
382	2	2026-09-01	2027-01-20
383	1	2026-09-01	2027-01-20
384	2	2026-09-01	2027-01-20
385	1	2026-09-01	2027-01-20
386	2	2026-09-01	2027-01-20
387	1	2026-09-01	2027-01-20
388	2	2026-09-01	2027-01-20
389	1	2026-09-01	2027-01-20
390	2	2026-09-01	2027-01-20
391	1	2026-09-01	2027-01-20
392	2	2026-09-01	2027-01-20
393	1	2026-09-01	2027-01-20
394	2	2026-09-01	2027-01-20
395	1	2026-09-01	2027-01-20
396	2	2026-09-01	2027-01-20
397	1	2026-09-01	2027-01-20
398	2	2026-09-01	2027-01-20
399	1	2026-09-01	2027-01-20
400	2	2026-09-01	2027-01-20
401	1	2026-09-01	2027-01-20
402	2	2026-09-01	2027-01-20
403	1	2026-09-01	2027-01-20
404	2	2026-09-01	2027-01-20
405	1	2026-09-01	2027-01-20
406	2	2026-09-01	2027-01-20
407	1	2026-09-01	2027-01-20
408	2	2026-09-01	2027-01-20
409	1	2026-09-01	2027-01-20
410	2	2026-09-01	2027-01-20
411	1	2026-09-01	2027-01-20
412	2	2026-09-01	2027-01-20
413	1	2026-09-01	2027-01-20
414	2	2026-09-01	2027-01-20
415	1	2026-09-01	2027-01-20
416	2	2026-09-01	2027-01-20
417	1	2026-09-01	2027-01-20
418	2	2026-09-01	2027-01-20
419	1	2026-09-01	2027-01-20
420	2	2026-09-01	2027-01-20
421	1	2026-09-01	2027-01-20
422	2	2026-09-01	2027-01-20
423	1	2026-09-01	2027-01-20
424	2	2026-09-01	2027-01-20
425	1	2026-09-01	2027-01-20
426	2	2026-09-01	2027-01-20
427	1	2026-09-01	2027-01-20
428	2	2026-09-01	2027-01-20
429	1	2026-09-01	2027-01-20
430	2	2026-09-01	2027-01-20
431	1	2026-09-01	2027-01-20
432	2	2026-09-01	2027-01-20
433	1	2026-09-01	2027-01-20
434	2	2026-09-01	2027-01-20
435	1	2026-09-01	2027-01-20
436	2	2026-09-01	2027-01-20
437	1	2026-09-01	2027-01-20
438	2	2026-09-01	2027-01-20
439	1	2026-09-01	2027-01-20
440	2	2026-09-01	2027-01-20
441	1	2026-09-01	2027-01-20
442	2	2026-09-01	2027-01-20
443	1	2026-09-01	2027-01-20
444	2	2026-09-01	2027-01-20
445	1	2026-09-01	2027-01-20
446	2	2026-09-01	2027-01-20
447	1	2026-09-01	2027-01-20
448	2	2026-09-01	2027-01-20
449	1	2026-09-01	2027-01-20
450	2	2026-09-01	2027-01-20
451	1	2026-09-01	2027-01-20
452	2	2026-09-01	2027-01-20
453	1	2026-09-01	2027-01-20
454	2	2026-09-01	2027-01-20
455	1	2026-09-01	2027-01-20
456	2	2026-09-01	2027-01-20
457	1	2026-09-01	2027-01-20
458	2	2026-09-01	2027-01-20
459	1	2026-09-01	2027-01-20
460	2	2026-09-01	2027-01-20
461	1	2026-09-01	2027-01-20
462	2	2026-09-01	2027-01-20
463	1	2026-09-01	2027-01-20
464	2	2026-09-01	2027-01-20
465	1	2026-09-01	2027-01-20
466	2	2026-09-01	2027-01-20
467	1	2026-09-01	2027-01-20
468	2	2026-09-01	2027-01-20
469	1	2026-09-01	2027-01-20
470	2	2026-09-01	2027-01-20
471	1	2026-09-01	2027-01-20
472	2	2026-09-01	2027-01-20
473	1	2026-09-01	2027-01-20
474	2	2026-09-01	2027-01-20
475	1	2026-09-01	2027-01-20
476	2	2026-09-01	2027-01-20
477	1	2026-09-01	2027-01-20
478	2	2026-09-01	2027-01-20
479	1	2026-09-01	2027-01-20
480	2	2026-09-01	2027-01-20
481	1	2026-09-01	2027-01-20
482	2	2026-09-01	2027-01-20
483	1	2026-09-01	2027-01-20
484	2	2026-09-01	2027-01-20
485	1	2026-09-01	2027-01-20
486	2	2026-09-01	2027-01-20
487	1	2026-09-01	2027-01-20
488	2	2026-09-01	2027-01-20
489	1	2026-09-01	2027-01-20
490	2	2026-09-01	2027-01-20
491	1	2026-09-01	2027-01-20
492	2	2026-09-01	2027-01-20
493	1	2026-09-01	2027-01-20
494	2	2026-09-01	2027-01-20
495	1	2026-09-01	2027-01-20
496	2	2026-09-01	2027-01-20
497	1	2026-09-01	2027-01-20
498	2	2026-09-01	2027-01-20
499	1	2026-09-01	2027-01-20
500	2	2026-09-01	2027-01-20
501	1	2026-09-01	2027-01-20
502	2	2026-09-01	2027-01-20
503	1	2026-09-01	2027-01-20
504	2	2026-09-01	2027-01-20
505	1	2026-09-01	2027-01-20
506	2	2026-09-01	2027-01-20
507	1	2026-09-01	2027-01-20
508	2	2026-09-01	2027-01-20
509	1	2026-09-01	2027-01-20
510	2	2026-09-01	2027-01-20
511	1	2026-09-01	2027-01-20
512	2	2026-09-01	2027-01-20
513	1	2026-09-01	2027-01-20
514	2	2026-09-01	2027-01-20
515	1	2026-09-01	2027-01-20
516	2	2026-09-01	2027-01-20
517	1	2026-09-01	2027-01-20
518	2	2026-09-01	2027-01-20
519	1	2026-09-01	2027-01-20
520	2	2026-09-01	2027-01-20
521	1	2026-09-01	2027-01-20
522	2	2026-09-01	2027-01-20
523	1	2026-09-01	2027-01-20
524	2	2026-09-01	2027-01-20
525	1	2026-09-01	2027-01-20
526	2	2026-09-01	2027-01-20
527	1	2026-09-01	2027-01-20
528	2	2026-09-01	2027-01-20
529	1	2026-09-01	2027-01-20
530	2	2026-09-01	2027-01-20
531	1	2026-09-01	2027-01-20
532	2	2026-09-01	2027-01-20
533	1	2026-09-01	2027-01-20
534	2	2026-09-01	2027-01-20
535	1	2026-09-01	2027-01-20
536	2	2026-09-01	2027-01-20
537	1	2026-09-01	2027-01-20
538	2	2026-09-01	2027-01-20
539	1	2026-09-01	2027-01-20
540	2	2026-09-01	2027-01-20
541	1	2026-09-01	2027-01-20
542	2	2026-09-01	2027-01-20
543	1	2026-09-01	2027-01-20
544	2	2026-09-01	2027-01-20
545	1	2026-09-01	2027-01-20
546	2	2026-09-01	2027-01-20
547	1	2026-09-01	2027-01-20
548	2	2026-09-01	2027-01-20
549	1	2026-09-01	2027-01-20
550	2	2026-09-01	2027-01-20
551	1	2026-09-01	2027-01-20
552	2	2026-09-01	2027-01-20
553	1	2026-09-01	2027-01-20
554	2	2026-09-01	2027-01-20
555	1	2026-09-01	2027-01-20
556	2	2026-09-01	2027-01-20
557	1	2026-09-01	2027-01-20
558	2	2026-09-01	2027-01-20
559	1	2026-09-01	2027-01-20
560	2	2026-09-01	2027-01-20
561	1	2026-09-01	2027-01-20
562	2	2026-09-01	2027-01-20
563	1	2026-09-01	2027-01-20
564	2	2026-09-01	2027-01-20
565	1	2026-09-01	2027-01-20
566	2	2026-09-01	2027-01-20
567	1	2026-09-01	2027-01-20
568	2	2026-09-01	2027-01-20
569	1	2026-09-01	2027-01-20
570	2	2026-09-01	2027-01-20
571	1	2026-09-01	2027-01-20
572	2	2026-09-01	2027-01-20
573	1	2026-09-01	2027-01-20
574	2	2026-09-01	2027-01-20
575	1	2026-09-01	2027-01-20
576	2	2026-09-01	2027-01-20
577	1	2026-09-01	2027-01-20
578	2	2026-09-01	2027-01-20
579	1	2026-09-01	2027-01-20
580	2	2026-09-01	2027-01-20
581	1	2026-09-01	2027-01-20
582	2	2026-09-01	2027-01-20
583	1	2026-09-01	2027-01-20
584	2	2026-09-01	2027-01-20
585	1	2026-09-01	2027-01-20
586	2	2026-09-01	2027-01-20
587	1	2026-09-01	2027-01-20
588	2	2026-09-01	2027-01-20
589	1	2026-09-01	2027-01-20
590	2	2026-09-01	2027-01-20
591	1	2026-09-01	2027-01-20
592	2	2026-09-01	2027-01-20
593	1	2026-09-01	2027-01-20
594	2	2026-09-01	2027-01-20
595	1	2026-09-01	2027-01-20
596	2	2026-09-01	2027-01-20
597	1	2026-09-01	2027-01-20
598	2	2026-09-01	2027-01-20
599	1	2026-09-01	2027-01-20
600	2	2026-09-01	2027-01-20
601	1	2026-09-01	2027-01-20
602	2	2026-09-01	2027-01-20
603	1	2026-09-01	2027-01-20
604	2	2026-09-01	2027-01-20
605	1	2026-09-01	2027-01-20
606	2	2026-09-01	2027-01-20
607	1	2026-09-01	2027-01-20
608	2	2026-09-01	2027-01-20
609	1	2026-09-01	2027-01-20
610	2	2026-09-01	2027-01-20
611	1	2026-09-01	2027-01-20
612	2	2026-09-01	2027-01-20
613	1	2026-09-01	2027-01-20
614	2	2026-09-01	2027-01-20
615	1	2026-09-01	2027-01-20
616	2	2026-09-01	2027-01-20
617	1	2026-09-01	2027-01-20
618	2	2026-09-01	2027-01-20
619	1	2026-09-01	2027-01-20
620	2	2026-09-01	2027-01-20
621	1	2026-09-01	2027-01-20
622	2	2026-09-01	2027-01-20
623	1	2026-09-01	2027-01-20
624	2	2026-09-01	2027-01-20
625	1	2026-09-01	2027-01-20
626	2	2026-09-01	2027-01-20
627	1	2026-09-01	2027-01-20
628	2	2026-09-01	2027-01-20
629	1	2026-09-01	2027-01-20
630	2	2026-09-01	2027-01-20
631	1	2026-09-01	2027-01-20
632	2	2026-09-01	2027-01-20
633	1	2026-09-01	2027-01-20
634	2	2026-09-01	2027-01-20
635	1	2026-09-01	2027-01-20
636	2	2026-09-01	2027-01-20
637	1	2026-09-01	2027-01-20
638	2	2026-09-01	2027-01-20
639	1	2026-09-01	2027-01-20
640	2	2026-09-01	2027-01-20
641	1	2026-09-01	2027-01-20
642	2	2026-09-01	2027-01-20
643	1	2026-09-01	2027-01-20
644	2	2026-09-01	2027-01-20
645	1	2026-09-01	2027-01-20
646	2	2026-09-01	2027-01-20
647	1	2026-09-01	2027-01-20
648	2	2026-09-01	2027-01-20
649	1	2026-09-01	2027-01-20
650	2	2026-09-01	2027-01-20
651	1	2026-09-01	2027-01-20
652	2	2026-09-01	2027-01-20
653	1	2026-09-01	2027-01-20
654	2	2026-09-01	2027-01-20
655	1	2026-09-01	2027-01-20
656	2	2026-09-01	2027-01-20
657	1	2026-09-01	2027-01-20
658	2	2026-09-01	2027-01-20
659	1	2026-09-01	2027-01-20
660	2	2026-09-01	2027-01-20
661	1	2026-09-01	2027-01-20
662	2	2026-09-01	2027-01-20
663	1	2026-09-01	2027-01-20
664	2	2026-09-01	2027-01-20
665	1	2026-09-01	2027-01-20
666	2	2026-09-01	2027-01-20
667	1	2026-09-01	2027-01-20
668	2	2026-09-01	2027-01-20
669	1	2026-09-01	2027-01-20
670	2	2026-09-01	2027-01-20
671	1	2026-09-01	2027-01-20
672	2	2026-09-01	2027-01-20
673	1	2026-09-01	2027-01-20
674	2	2026-09-01	2027-01-20
675	1	2026-09-01	2027-01-20
676	2	2026-09-01	2027-01-20
677	1	2026-09-01	2027-01-20
678	2	2026-09-01	2027-01-20
679	1	2026-09-01	2027-01-20
680	2	2026-09-01	2027-01-20
681	1	2026-09-01	2027-01-20
682	2	2026-09-01	2027-01-20
683	1	2026-09-01	2027-01-20
684	2	2026-09-01	2027-01-20
685	1	2026-09-01	2027-01-20
686	2	2026-09-01	2027-01-20
687	1	2026-09-01	2027-01-20
688	2	2026-09-01	2027-01-20
689	1	2026-09-01	2027-01-20
690	2	2026-09-01	2027-01-20
691	1	2026-09-01	2027-01-20
692	2	2026-09-01	2027-01-20
693	1	2026-09-01	2027-01-20
694	2	2026-09-01	2027-01-20
695	1	2026-09-01	2027-01-20
696	2	2026-09-01	2027-01-20
697	1	2026-09-01	2027-01-20
698	2	2026-09-01	2027-01-20
699	1	2026-09-01	2027-01-20
700	2	2026-09-01	2027-01-20
701	1	2026-09-01	2027-01-20
702	2	2026-09-01	2027-01-20
703	1	2026-09-01	2027-01-20
704	2	2026-09-01	2027-01-20
705	1	2026-09-01	2027-01-20
706	2	2026-09-01	2027-01-20
707	1	2026-09-01	2027-01-20
708	2	2026-09-01	2027-01-20
709	1	2026-09-01	2027-01-20
710	2	2026-09-01	2027-01-20
711	1	2026-09-01	2027-01-20
712	2	2026-09-01	2027-01-20
713	1	2026-09-01	2027-01-20
714	2	2026-09-01	2027-01-20
715	1	2026-09-01	2027-01-20
716	2	2026-09-01	2027-01-20
717	1	2026-09-01	2027-01-20
718	2	2026-09-01	2027-01-20
719	1	2026-09-01	2027-01-20
720	2	2026-09-01	2027-01-20
721	1	2026-09-01	2027-01-20
722	2	2026-09-01	2027-01-20
723	1	2026-09-01	2027-01-20
724	2	2026-09-01	2027-01-20
725	1	2026-09-01	2027-01-20
726	2	2026-09-01	2027-01-20
727	1	2026-09-01	2027-01-20
728	2	2026-09-01	2027-01-20
729	1	2026-09-01	2027-01-20
730	2	2026-09-01	2027-01-20
731	1	2026-09-01	2027-01-20
732	2	2026-09-01	2027-01-20
733	1	2026-09-01	2027-01-20
734	2	2026-09-01	2027-01-20
735	1	2026-09-01	2027-01-20
736	2	2026-09-01	2027-01-20
737	1	2026-09-01	2027-01-20
738	2	2026-09-01	2027-01-20
739	1	2026-09-01	2027-01-20
740	2	2026-09-01	2027-01-20
741	1	2026-09-01	2027-01-20
742	2	2026-09-01	2027-01-20
743	1	2026-09-01	2027-01-20
744	2	2026-09-01	2027-01-20
745	1	2026-09-01	2027-01-20
746	2	2026-09-01	2027-01-20
747	1	2026-09-01	2027-01-20
748	2	2026-09-01	2027-01-20
749	1	2026-09-01	2027-01-20
750	2	2026-09-01	2027-01-20
751	1	2026-09-01	2027-01-20
752	2	2026-09-01	2027-01-20
753	1	2026-09-01	2027-01-20
754	2	2026-09-01	2027-01-20
755	1	2026-09-01	2027-01-20
756	2	2026-09-01	2027-01-20
757	1	2026-09-01	2027-01-20
758	2	2026-09-01	2027-01-20
759	1	2026-09-01	2027-01-20
760	2	2026-09-01	2027-01-20
761	1	2026-09-01	2027-01-20
762	2	2026-09-01	2027-01-20
763	1	2026-09-01	2027-01-20
764	2	2026-09-01	2027-01-20
765	1	2026-09-01	2027-01-20
766	2	2026-09-01	2027-01-20
767	1	2026-09-01	2027-01-20
768	2	2026-09-01	2027-01-20
769	1	2026-09-01	2027-01-20
770	2	2026-09-01	2027-01-20
771	1	2026-09-01	2027-01-20
772	2	2026-09-01	2027-01-20
773	1	2026-09-01	2027-01-20
774	2	2026-09-01	2027-01-20
775	1	2026-09-01	2027-01-20
776	2	2026-09-01	2027-01-20
777	1	2026-09-01	2027-01-20
778	2	2026-09-01	2027-01-20
779	1	2026-09-01	2027-01-20
780	2	2026-09-01	2027-01-20
781	1	2026-09-01	2027-01-20
782	2	2026-09-01	2027-01-20
783	1	2026-09-01	2027-01-20
784	2	2026-09-01	2027-01-20
785	1	2026-09-01	2027-01-20
786	2	2026-09-01	2027-01-20
787	1	2026-09-01	2027-01-20
788	2	2026-09-01	2027-01-20
789	1	2026-09-01	2027-01-20
790	2	2026-09-01	2027-01-20
791	1	2026-09-01	2027-01-20
792	2	2026-09-01	2027-01-20
793	1	2026-09-01	2027-01-20
794	2	2026-09-01	2027-01-20
795	1	2026-09-01	2027-01-20
796	2	2026-09-01	2027-01-20
797	1	2026-09-01	2027-01-20
798	2	2026-09-01	2027-01-20
799	1	2026-09-01	2027-01-20
800	2	2026-09-01	2027-01-20
801	1	2026-09-01	2027-01-20
802	2	2026-09-01	2027-01-20
803	1	2026-09-01	2027-01-20
804	2	2026-09-01	2027-01-20
805	1	2026-09-01	2027-01-20
806	2	2026-09-01	2027-01-20
807	1	2026-09-01	2027-01-20
808	2	2026-09-01	2027-01-20
809	1	2026-09-01	2027-01-20
810	2	2026-09-01	2027-01-20
811	1	2026-09-01	2027-01-20
812	2	2026-09-01	2027-01-20
813	1	2026-09-01	2027-01-20
814	2	2026-09-01	2027-01-20
815	1	2026-09-01	2027-01-20
816	2	2026-09-01	2027-01-20
817	1	2026-09-01	2027-01-20
818	2	2026-09-01	2027-01-20
819	1	2026-09-01	2027-01-20
820	2	2026-09-01	2027-01-20
821	1	2026-09-01	2027-01-20
822	2	2026-09-01	2027-01-20
823	1	2026-09-01	2027-01-20
824	2	2026-09-01	2027-01-20
825	1	2026-09-01	2027-01-20
826	2	2026-09-01	2027-01-20
827	1	2026-09-01	2027-01-20
828	2	2026-09-01	2027-01-20
829	1	2026-09-01	2027-01-20
830	2	2026-09-01	2027-01-20
831	1	2026-09-01	2027-01-20
832	2	2026-09-01	2027-01-20
833	1	2026-09-01	2027-01-20
834	2	2026-09-01	2027-01-20
835	1	2026-09-01	2027-01-20
836	2	2026-09-01	2027-01-20
837	1	2026-09-01	2027-01-20
838	2	2026-09-01	2027-01-20
839	1	2026-09-01	2027-01-20
840	2	2026-09-01	2027-01-20
841	1	2026-09-01	2027-01-20
842	2	2026-09-01	2027-01-20
843	1	2026-09-01	2027-01-20
844	2	2026-09-01	2027-01-20
845	1	2026-09-01	2027-01-20
846	2	2026-09-01	2027-01-20
847	1	2026-09-01	2027-01-20
848	2	2026-09-01	2027-01-20
849	1	2026-09-01	2027-01-20
850	2	2026-09-01	2027-01-20
851	1	2026-09-01	2027-01-20
852	2	2026-09-01	2027-01-20
853	1	2026-09-01	2027-01-20
854	2	2026-09-01	2027-01-20
855	1	2026-09-01	2027-01-20
856	2	2026-09-01	2027-01-20
857	1	2026-09-01	2027-01-20
858	2	2026-09-01	2027-01-20
859	1	2026-09-01	2027-01-20
860	2	2026-09-01	2027-01-20
861	1	2026-09-01	2027-01-20
862	2	2026-09-01	2027-01-20
863	1	2026-09-01	2027-01-20
864	2	2026-09-01	2027-01-20
865	1	2026-09-01	2027-01-20
866	2	2026-09-01	2027-01-20
867	1	2026-09-01	2027-01-20
868	2	2026-09-01	2027-01-20
869	1	2026-09-01	2027-01-20
870	2	2026-09-01	2027-01-20
871	1	2026-09-01	2027-01-20
872	2	2026-09-01	2027-01-20
873	1	2026-09-01	2027-01-20
874	2	2026-09-01	2027-01-20
875	1	2026-09-01	2027-01-20
876	2	2026-09-01	2027-01-20
877	1	2026-09-01	2027-01-20
878	2	2026-09-01	2027-01-20
879	1	2026-09-01	2027-01-20
880	2	2026-09-01	2027-01-20
881	1	2026-09-01	2027-01-20
882	2	2026-09-01	2027-01-20
883	1	2026-09-01	2027-01-20
884	2	2026-09-01	2027-01-20
885	1	2026-09-01	2027-01-20
886	2	2026-09-01	2027-01-20
887	1	2026-09-01	2027-01-20
888	2	2026-09-01	2027-01-20
889	1	2026-09-01	2027-01-20
890	2	2026-09-01	2027-01-20
891	1	2026-09-01	2027-01-20
892	2	2026-09-01	2027-01-20
893	1	2026-09-01	2027-01-20
894	2	2026-09-01	2027-01-20
895	1	2026-09-01	2027-01-20
896	2	2026-09-01	2027-01-20
897	1	2026-09-01	2027-01-20
898	2	2026-09-01	2027-01-20
899	1	2026-09-01	2027-01-20
900	2	2026-09-01	2027-01-20
901	1	2026-09-01	2027-01-20
902	2	2026-09-01	2027-01-20
903	1	2026-09-01	2027-01-20
904	2	2026-09-01	2027-01-20
905	1	2026-09-01	2027-01-20
906	2	2026-09-01	2027-01-20
907	1	2026-09-01	2027-01-20
908	2	2026-09-01	2027-01-20
909	1	2026-09-01	2027-01-20
910	2	2026-09-01	2027-01-20
911	1	2026-09-01	2027-01-20
912	2	2026-09-01	2027-01-20
913	1	2026-09-01	2027-01-20
914	2	2026-09-01	2027-01-20
915	1	2026-09-01	2027-01-20
916	2	2026-09-01	2027-01-20
917	1	2026-09-01	2027-01-20
918	2	2026-09-01	2027-01-20
919	1	2026-09-01	2027-01-20
920	2	2026-09-01	2027-01-20
921	1	2026-09-01	2027-01-20
922	2	2026-09-01	2027-01-20
923	1	2026-09-01	2027-01-20
924	2	2026-09-01	2027-01-20
925	1	2026-09-01	2027-01-20
926	2	2026-09-01	2027-01-20
927	1	2026-09-01	2027-01-20
928	2	2026-09-01	2027-01-20
929	1	2026-09-01	2027-01-20
930	2	2026-09-01	2027-01-20
931	1	2026-09-01	2027-01-20
932	2	2026-09-01	2027-01-20
933	1	2026-09-01	2027-01-20
934	2	2026-09-01	2027-01-20
935	1	2026-09-01	2027-01-20
936	2	2026-09-01	2027-01-20
937	1	2026-09-01	2027-01-20
938	2	2026-09-01	2027-01-20
939	1	2026-09-01	2027-01-20
940	2	2026-09-01	2027-01-20
941	1	2026-09-01	2027-01-20
942	2	2026-09-01	2027-01-20
943	1	2026-09-01	2027-01-20
944	2	2026-09-01	2027-01-20
945	1	2026-09-01	2027-01-20
946	2	2026-09-01	2027-01-20
947	1	2026-09-01	2027-01-20
948	2	2026-09-01	2027-01-20
949	1	2026-09-01	2027-01-20
950	2	2026-09-01	2027-01-20
951	1	2026-09-01	2027-01-20
952	2	2026-09-01	2027-01-20
953	1	2026-09-01	2027-01-20
954	2	2026-09-01	2027-01-20
955	1	2026-09-01	2027-01-20
956	2	2026-09-01	2027-01-20
957	1	2026-09-01	2027-01-20
958	2	2026-09-01	2027-01-20
959	1	2026-09-01	2027-01-20
960	2	2026-09-01	2027-01-20
961	1	2026-09-01	2027-01-20
962	2	2026-09-01	2027-01-20
963	1	2026-09-01	2027-01-20
964	2	2026-09-01	2027-01-20
965	1	2026-09-01	2027-01-20
966	2	2026-09-01	2027-01-20
967	1	2026-09-01	2027-01-20
968	2	2026-09-01	2027-01-20
969	1	2026-09-01	2027-01-20
970	2	2026-09-01	2027-01-20
971	1	2026-09-01	2027-01-20
972	2	2026-09-01	2027-01-20
973	1	2026-09-01	2027-01-20
974	2	2026-09-01	2027-01-20
975	1	2026-09-01	2027-01-20
976	2	2026-09-01	2027-01-20
977	1	2026-09-01	2027-01-20
978	2	2026-09-01	2027-01-20
979	1	2026-09-01	2027-01-20
980	2	2026-09-01	2027-01-20
981	1	2026-09-01	2027-01-20
982	2	2026-09-01	2027-01-20
983	1	2026-09-01	2027-01-20
984	2	2026-09-01	2027-01-20
985	1	2026-09-01	2027-01-20
986	2	2026-09-01	2027-01-20
987	1	2026-09-01	2027-01-20
988	2	2026-09-01	2027-01-20
989	1	2026-09-01	2027-01-20
990	2	2026-09-01	2027-01-20
991	1	2026-09-01	2027-01-20
992	2	2026-09-01	2027-01-20
993	1	2026-09-01	2027-01-20
994	2	2026-09-01	2027-01-20
995	1	2026-09-01	2027-01-20
996	2	2026-09-01	2027-01-20
997	1	2026-09-01	2027-01-20
998	2	2026-09-01	2027-01-20
999	1	2026-09-01	2027-01-20
1000	2	2026-09-01	2027-01-20
1001	1	2026-09-01	2027-01-20
1002	2	2026-09-01	2027-01-20
1003	1	2026-09-01	2027-01-20
1004	2	2026-09-01	2027-01-20
1005	1	2026-09-01	2027-01-20
1006	2	2026-09-01	2027-01-20
1007	1	2026-09-01	2027-01-20
1008	2	2026-09-01	2027-01-20
1009	1	2026-09-01	2027-01-20
1010	2	2026-09-01	2027-01-20
1011	1	2026-09-01	2027-01-20
1012	2	2026-09-01	2027-01-20
1013	1	2026-09-01	2027-01-20
1014	2	2026-09-01	2027-01-20
1015	1	2026-09-01	2027-01-20
1016	2	2026-09-01	2027-01-20
1017	1	2026-09-01	2027-01-20
1018	2	2026-09-01	2027-01-20
1019	1	2026-09-01	2027-01-20
1020	2	2026-09-01	2027-01-20
1021	1	2026-09-01	2027-01-20
1022	2	2026-09-01	2027-01-20
1023	1	2026-09-01	2027-01-20
1024	2	2026-09-01	2027-01-20
1025	1	2026-09-01	2027-01-20
1026	2	2026-09-01	2027-01-20
1027	1	2026-09-01	2027-01-20
1028	2	2026-09-01	2027-01-20
1029	1	2026-09-01	2027-01-20
1030	2	2026-09-01	2027-01-20
1031	1	2026-09-01	2027-01-20
1032	2	2026-09-01	2027-01-20
1033	1	2026-09-01	2027-01-20
1034	2	2026-09-01	2027-01-20
1035	1	2026-09-01	2027-01-20
1036	2	2026-09-01	2027-01-20
1037	1	2026-09-01	2027-01-20
1038	2	2026-09-01	2027-01-20
1039	1	2026-09-01	2027-01-20
1040	2	2026-09-01	2027-01-20
1041	1	2026-09-01	2027-01-20
1042	2	2026-09-01	2027-01-20
1043	1	2026-09-01	2027-01-20
1044	2	2026-09-01	2027-01-20
1045	1	2026-09-01	2027-01-20
1046	2	2026-09-01	2027-01-20
1047	1	2026-09-01	2027-01-20
1048	2	2026-09-01	2027-01-20
1049	1	2026-09-01	2027-01-20
1050	2	2026-09-01	2027-01-20
1051	1	2026-09-01	2027-01-20
1052	2	2026-09-01	2027-01-20
1053	1	2026-09-01	2027-01-20
1054	2	2026-09-01	2027-01-20
1055	1	2026-09-01	2027-01-20
1056	2	2026-09-01	2027-01-20
1057	1	2026-09-01	2027-01-20
1058	2	2026-09-01	2027-01-20
1059	1	2026-09-01	2027-01-20
1060	2	2026-09-01	2027-01-20
1061	1	2026-09-01	2027-01-20
1062	2	2026-09-01	2027-01-20
1063	1	2026-09-01	2027-01-20
1064	2	2026-09-01	2027-01-20
1065	1	2026-09-01	2027-01-20
1066	2	2026-09-01	2027-01-20
1067	1	2026-09-01	2027-01-20
1068	2	2026-09-01	2027-01-20
1069	1	2026-09-01	2027-01-20
1070	2	2026-09-01	2027-01-20
1071	1	2026-09-01	2027-01-20
1072	2	2026-09-01	2027-01-20
1073	1	2026-09-01	2027-01-20
1074	2	2026-09-01	2027-01-20
1075	1	2026-09-01	2027-01-20
1076	2	2026-09-01	2027-01-20
1077	1	2026-09-01	2027-01-20
1078	2	2026-09-01	2027-01-20
1079	1	2026-09-01	2027-01-20
1080	2	2026-09-01	2027-01-20
1081	1	2026-09-01	2027-01-20
1082	2	2026-09-01	2027-01-20
1083	1	2026-09-01	2027-01-20
1084	2	2026-09-01	2027-01-20
1085	1	2026-09-01	2027-01-20
1086	2	2026-09-01	2027-01-20
1087	1	2026-09-01	2027-01-20
1088	2	2026-09-01	2027-01-20
1089	1	2026-09-01	2027-01-20
1090	2	2026-09-01	2027-01-20
1091	1	2026-09-01	2027-01-20
1092	2	2026-09-01	2027-01-20
1093	1	2026-09-01	2027-01-20
1094	2	2026-09-01	2027-01-20
1095	1	2026-09-01	2027-01-20
1096	2	2026-09-01	2027-01-20
1097	1	2026-09-01	2027-01-20
1098	2	2026-09-01	2027-01-20
1099	1	2026-09-01	2027-01-20
1100	2	2026-09-01	2027-01-20
1101	1	2026-09-01	2027-01-20
1102	2	2026-09-01	2027-01-20
1103	1	2026-09-01	2027-01-20
1104	2	2026-09-01	2027-01-20
1105	1	2026-09-01	2027-01-20
1106	2	2026-09-01	2027-01-20
1107	1	2026-09-01	2027-01-20
1108	2	2026-09-01	2027-01-20
1109	1	2026-09-01	2027-01-20
1110	2	2026-09-01	2027-01-20
1111	1	2026-09-01	2027-01-20
1112	2	2026-09-01	2027-01-20
1113	1	2026-09-01	2027-01-20
1114	2	2026-09-01	2027-01-20
1115	1	2026-09-01	2027-01-20
1116	2	2026-09-01	2027-01-20
1117	1	2026-09-01	2027-01-20
1118	2	2026-09-01	2027-01-20
1119	1	2026-09-01	2027-01-20
1120	2	2026-09-01	2027-01-20
1121	1	2026-09-01	2027-01-20
1122	2	2026-09-01	2027-01-20
1123	1	2026-09-01	2027-01-20
1124	2	2026-09-01	2027-01-20
1125	1	2026-09-01	2027-01-20
1126	2	2026-09-01	2027-01-20
1127	1	2026-09-01	2027-01-20
1128	2	2026-09-01	2027-01-20
1129	1	2026-09-01	2027-01-20
1130	2	2026-09-01	2027-01-20
1131	1	2026-09-01	2027-01-20
1132	2	2026-09-01	2027-01-20
1133	1	2026-09-01	2027-01-20
1134	2	2026-09-01	2027-01-20
1135	1	2026-09-01	2027-01-20
1136	2	2026-09-01	2027-01-20
1137	1	2026-09-01	2027-01-20
1138	2	2026-09-01	2027-01-20
1139	1	2026-09-01	2027-01-20
1140	2	2026-09-01	2027-01-20
1141	1	2026-09-01	2027-01-20
1142	2	2026-09-01	2027-01-20
1143	1	2026-09-01	2027-01-20
1144	2	2026-09-01	2027-01-20
1145	1	2026-09-01	2027-01-20
1146	2	2026-09-01	2027-01-20
1147	1	2026-09-01	2027-01-20
1148	2	2026-09-01	2027-01-20
1149	1	2026-09-01	2027-01-20
1150	2	2026-09-01	2027-01-20
1151	1	2026-09-01	2027-01-20
1152	2	2026-09-01	2027-01-20
1153	1	2026-09-01	2027-01-20
1154	2	2026-09-01	2027-01-20
1155	1	2026-09-01	2027-01-20
1156	2	2026-09-01	2027-01-20
1157	1	2026-09-01	2027-01-20
1158	2	2026-09-01	2027-01-20
1159	1	2026-09-01	2027-01-20
1160	2	2026-09-01	2027-01-20
1161	1	2026-09-01	2027-01-20
1162	2	2026-09-01	2027-01-20
1163	1	2026-09-01	2027-01-20
1164	2	2026-09-01	2027-01-20
1165	1	2026-09-01	2027-01-20
1166	2	2026-09-01	2027-01-20
1167	1	2026-09-01	2027-01-20
1168	2	2026-09-01	2027-01-20
1169	1	2026-09-01	2027-01-20
1170	2	2026-09-01	2027-01-20
1171	1	2026-09-01	2027-01-20
1172	2	2026-09-01	2027-01-20
1173	1	2026-09-01	2027-01-20
1174	2	2026-09-01	2027-01-20
1175	1	2026-09-01	2027-01-20
1176	2	2026-09-01	2027-01-20
1177	1	2026-09-01	2027-01-20
1178	2	2026-09-01	2027-01-20
1179	1	2026-09-01	2027-01-20
1180	2	2026-09-01	2027-01-20
1181	1	2026-09-01	2027-01-20
1182	2	2026-09-01	2027-01-20
1183	1	2026-09-01	2027-01-20
1184	2	2026-09-01	2027-01-20
1185	1	2026-09-01	2027-01-20
1186	2	2026-09-01	2027-01-20
1187	1	2026-09-01	2027-01-20
1188	2	2026-09-01	2027-01-20
1189	1	2026-09-01	2027-01-20
1190	2	2026-09-01	2027-01-20
1191	1	2026-09-01	2027-01-20
1192	2	2026-09-01	2027-01-20
1193	1	2026-09-01	2027-01-20
1194	2	2026-09-01	2027-01-20
1195	1	2026-09-01	2027-01-20
1196	2	2026-09-01	2027-01-20
1197	1	2026-09-01	2027-01-20
1198	2	2026-09-01	2027-01-20
1199	1	2026-09-01	2027-01-20
1200	2	2026-09-01	2027-01-20
1201	1	2026-09-01	2027-01-20
1202	2	2026-09-01	2027-01-20
1203	1	2026-09-01	2027-01-20
1204	2	2026-09-01	2027-01-20
1205	1	2026-09-01	2027-01-20
1206	2	2026-09-01	2027-01-20
1207	1	2026-09-01	2027-01-20
1208	2	2026-09-01	2027-01-20
1209	1	2026-09-01	2027-01-20
1210	2	2026-09-01	2027-01-20
1211	1	2026-09-01	2027-01-20
1212	2	2026-09-01	2027-01-20
1213	1	2026-09-01	2027-01-20
1214	2	2026-09-01	2027-01-20
1215	1	2026-09-01	2027-01-20
1216	2	2026-09-01	2027-01-20
1217	1	2026-09-01	2027-01-20
1218	2	2026-09-01	2027-01-20
1219	1	2026-09-01	2027-01-20
1220	2	2026-09-01	2027-01-20
1221	1	2026-09-01	2027-01-20
1222	2	2026-09-01	2027-01-20
1223	1	2026-09-01	2027-01-20
1224	2	2026-09-01	2027-01-20
1225	1	2026-09-01	2027-01-20
1226	2	2026-09-01	2027-01-20
1227	1	2026-09-01	2027-01-20
1228	2	2026-09-01	2027-01-20
1229	1	2026-09-01	2027-01-20
1230	2	2026-09-01	2027-01-20
1231	1	2026-09-01	2027-01-20
1232	2	2026-09-01	2027-01-20
1233	1	2026-09-01	2027-01-20
1234	2	2026-09-01	2027-01-20
1235	1	2026-09-01	2027-01-20
1236	2	2026-09-01	2027-01-20
1237	1	2026-09-01	2027-01-20
1238	2	2026-09-01	2027-01-20
1239	1	2026-09-01	2027-01-20
1240	2	2026-09-01	2027-01-20
1241	1	2026-09-01	2027-01-20
1242	2	2026-09-01	2027-01-20
1243	1	2026-09-01	2027-01-20
1244	2	2026-09-01	2027-01-20
1245	1	2026-09-01	2027-01-20
1246	2	2026-09-01	2027-01-20
1247	1	2026-09-01	2027-01-20
1248	2	2026-09-01	2027-01-20
1249	1	2026-09-01	2027-01-20
1250	2	2026-09-01	2027-01-20
1251	1	2026-09-01	2027-01-20
1252	2	2026-09-01	2027-01-20
1253	1	2026-09-01	2027-01-20
1254	2	2026-09-01	2027-01-20
1255	1	2026-09-01	2027-01-20
1256	2	2026-09-01	2027-01-20
1257	1	2026-09-01	2027-01-20
1258	2	2026-09-01	2027-01-20
1259	1	2026-09-01	2027-01-20
1260	2	2026-09-01	2027-01-20
1261	1	2026-09-01	2027-01-20
1262	2	2026-09-01	2027-01-20
1263	1	2026-09-01	2027-01-20
1264	2	2026-09-01	2027-01-20
1265	1	2026-09-01	2027-01-20
1266	2	2026-09-01	2027-01-20
1267	1	2026-09-01	2027-01-20
1268	2	2026-09-01	2027-01-20
1269	1	2026-09-01	2027-01-20
1270	2	2026-09-01	2027-01-20
1271	1	2026-09-01	2027-01-20
1272	2	2026-09-01	2027-01-20
1273	1	2026-09-01	2027-01-20
1274	2	2026-09-01	2027-01-20
1275	1	2026-09-01	2027-01-20
1276	2	2026-09-01	2027-01-20
1277	1	2026-09-01	2027-01-20
1278	2	2026-09-01	2027-01-20
1279	1	2026-09-01	2027-01-20
1280	2	2026-09-01	2027-01-20
1281	1	2026-09-01	2027-01-20
1282	2	2026-09-01	2027-01-20
1283	1	2026-09-01	2027-01-20
1284	2	2026-09-01	2027-01-20
1285	1	2026-09-01	2027-01-20
1286	2	2026-09-01	2027-01-20
1287	1	2026-09-01	2027-01-20
1288	2	2026-09-01	2027-01-20
1289	1	2026-09-01	2027-01-20
1290	2	2026-09-01	2027-01-20
1291	1	2026-09-01	2027-01-20
1292	2	2026-09-01	2027-01-20
1293	1	2026-09-01	2027-01-20
1294	2	2026-09-01	2027-01-20
1295	1	2026-09-01	2027-01-20
1296	2	2026-09-01	2027-01-20
1297	1	2026-09-01	2027-01-20
1298	2	2026-09-01	2027-01-20
1299	1	2026-09-01	2027-01-20
1300	2	2026-09-01	2027-01-20
1301	1	2026-09-01	2027-01-20
1302	2	2026-09-01	2027-01-20
1303	1	2026-09-01	2027-01-20
1304	2	2026-09-01	2027-01-20
1305	1	2026-09-01	2027-01-20
1306	2	2026-09-01	2027-01-20
1307	1	2026-09-01	2027-01-20
1308	2	2026-09-01	2027-01-20
1309	1	2026-09-01	2027-01-20
1310	2	2026-09-01	2027-01-20
1311	1	2026-09-01	2027-01-20
1312	2	2026-09-01	2027-01-20
1313	1	2026-09-01	2027-01-20
1314	2	2026-09-01	2027-01-20
1315	1	2026-09-01	2027-01-20
1316	2	2026-09-01	2027-01-20
1317	1	2026-09-01	2027-01-20
1318	2	2026-09-01	2027-01-20
1319	1	2026-09-01	2027-01-20
1320	2	2026-09-01	2027-01-20
1321	1	2026-09-01	2027-01-20
1322	2	2026-09-01	2027-01-20
1323	1	2026-09-01	2027-01-20
1324	2	2026-09-01	2027-01-20
1325	1	2026-09-01	2027-01-20
1326	2	2026-09-01	2027-01-20
1327	1	2026-09-01	2027-01-20
1328	2	2026-09-01	2027-01-20
1329	1	2026-09-01	2027-01-20
1330	2	2026-09-01	2027-01-20
1331	1	2026-09-01	2027-01-20
1332	2	2026-09-01	2027-01-20
1333	1	2026-09-01	2027-01-20
1334	2	2026-09-01	2027-01-20
1335	1	2026-09-01	2027-01-20
1336	2	2026-09-01	2027-01-20
1337	1	2026-09-01	2027-01-20
1338	2	2026-09-01	2027-01-20
1339	1	2026-09-01	2027-01-20
1340	2	2026-09-01	2027-01-20
1341	1	2026-09-01	2027-01-20
1342	2	2026-09-01	2027-01-20
1343	1	2026-09-01	2027-01-20
1344	2	2026-09-01	2027-01-20
1345	1	2026-09-01	2027-01-20
1346	2	2026-09-01	2027-01-20
1347	1	2026-09-01	2027-01-20
1348	2	2026-09-01	2027-01-20
1349	1	2026-09-01	2027-01-20
1350	2	2026-09-01	2027-01-20
1351	1	2026-09-01	2027-01-20
1352	2	2026-09-01	2027-01-20
1353	1	2026-09-01	2027-01-20
1354	2	2026-09-01	2027-01-20
1355	1	2026-09-01	2027-01-20
1356	2	2026-09-01	2027-01-20
1357	1	2026-09-01	2027-01-20
1358	2	2026-09-01	2027-01-20
1359	1	2026-09-01	2027-01-20
1360	2	2026-09-01	2027-01-20
1361	1	2026-09-01	2027-01-20
1362	2	2026-09-01	2027-01-20
1363	1	2026-09-01	2027-01-20
1364	2	2026-09-01	2027-01-20
1365	1	2026-09-01	2027-01-20
1366	2	2026-09-01	2027-01-20
1367	1	2026-09-01	2027-01-20
1368	2	2026-09-01	2027-01-20
1369	1	2026-09-01	2027-01-20
1370	2	2026-09-01	2027-01-20
1371	1	2026-09-01	2027-01-20
1372	2	2026-09-01	2027-01-20
1373	1	2026-09-01	2027-01-20
1374	2	2026-09-01	2027-01-20
1375	1	2026-09-01	2027-01-20
1376	2	2026-09-01	2027-01-20
1377	1	2026-09-01	2027-01-20
1378	2	2026-09-01	2027-01-20
1379	1	2026-09-01	2027-01-20
1380	2	2026-09-01	2027-01-20
1381	1	2026-09-01	2027-01-20
1382	2	2026-09-01	2027-01-20
1383	1	2026-09-01	2027-01-20
1384	2	2026-09-01	2027-01-20
1385	1	2026-09-01	2027-01-20
1386	2	2026-09-01	2027-01-20
1387	1	2026-09-01	2027-01-20
1388	2	2026-09-01	2027-01-20
1389	1	2026-09-01	2027-01-20
1390	2	2026-09-01	2027-01-20
1391	1	2026-09-01	2027-01-20
1392	2	2026-09-01	2027-01-20
1393	1	2026-09-01	2027-01-20
1394	2	2026-09-01	2027-01-20
1395	1	2026-09-01	2027-01-20
1396	2	2026-09-01	2027-01-20
1397	1	2026-09-01	2027-01-20
1398	2	2026-09-01	2027-01-20
1399	1	2026-09-01	2027-01-20
1400	2	2026-09-01	2027-01-20
1401	1	2026-09-01	2027-01-20
1402	2	2026-09-01	2027-01-20
1403	1	2026-09-01	2027-01-20
1404	2	2026-09-01	2027-01-20
1405	1	2026-09-01	2027-01-20
1406	2	2026-09-01	2027-01-20
1407	1	2026-09-01	2027-01-20
1408	2	2026-09-01	2027-01-20
1409	1	2026-09-01	2027-01-20
1410	2	2026-09-01	2027-01-20
1411	1	2026-09-01	2027-01-20
1412	2	2026-09-01	2027-01-20
1413	1	2026-09-01	2027-01-20
1414	2	2026-09-01	2027-01-20
1415	1	2026-09-01	2027-01-20
1416	2	2026-09-01	2027-01-20
1417	1	2026-09-01	2027-01-20
1418	2	2026-09-01	2027-01-20
1419	1	2026-09-01	2027-01-20
1420	2	2026-09-01	2027-01-20
1421	1	2026-09-01	2027-01-20
1422	2	2026-09-01	2027-01-20
1423	1	2026-09-01	2027-01-20
1424	2	2026-09-01	2027-01-20
1425	1	2026-09-01	2027-01-20
1426	2	2026-09-01	2027-01-20
1427	1	2026-09-01	2027-01-20
1428	2	2026-09-01	2027-01-20
1429	1	2026-09-01	2027-01-20
1430	2	2026-09-01	2027-01-20
1431	1	2026-09-01	2027-01-20
1432	2	2026-09-01	2027-01-20
1433	1	2026-09-01	2027-01-20
1434	2	2026-09-01	2027-01-20
1435	1	2026-09-01	2027-01-20
1436	2	2026-09-01	2027-01-20
1437	1	2026-09-01	2027-01-20
1438	2	2026-09-01	2027-01-20
1439	1	2026-09-01	2027-01-20
1440	2	2026-09-01	2027-01-20
1441	1	2026-09-01	2027-01-20
1442	2	2026-09-01	2027-01-20
1443	1	2026-09-01	2027-01-20
1444	2	2026-09-01	2027-01-20
1445	1	2026-09-01	2027-01-20
1446	2	2026-09-01	2027-01-20
1447	1	2026-09-01	2027-01-20
1448	2	2026-09-01	2027-01-20
1449	1	2026-09-01	2027-01-20
1450	2	2026-09-01	2027-01-20
1451	1	2026-09-01	2027-01-20
1452	2	2026-09-01	2027-01-20
1453	1	2026-09-01	2027-01-20
1454	2	2026-09-01	2027-01-20
1455	1	2026-09-01	2027-01-20
1456	2	2026-09-01	2027-01-20
1457	1	2026-09-01	2027-01-20
1458	2	2026-09-01	2027-01-20
1459	1	2026-09-01	2027-01-20
1460	2	2026-09-01	2027-01-20
1461	1	2026-09-01	2027-01-20
1462	2	2026-09-01	2027-01-20
1463	1	2026-09-01	2027-01-20
1464	2	2026-09-01	2027-01-20
1465	1	2026-09-01	2027-01-20
1466	2	2026-09-01	2027-01-20
1467	1	2026-09-01	2027-01-20
1468	2	2026-09-01	2027-01-20
1469	1	2026-09-01	2027-01-20
1470	2	2026-09-01	2027-01-20
1471	1	2026-09-01	2027-01-20
1472	2	2026-09-01	2027-01-20
1473	1	2026-09-01	2027-01-20
1474	2	2026-09-01	2027-01-20
1475	1	2026-09-01	2027-01-20
1476	2	2026-09-01	2027-01-20
1477	1	2026-09-01	2027-01-20
1478	2	2026-09-01	2027-01-20
1479	1	2026-09-01	2027-01-20
1480	2	2026-09-01	2027-01-20
1481	1	2026-09-01	2027-01-20
1482	2	2026-09-01	2027-01-20
1483	1	2026-09-01	2027-01-20
1484	2	2026-09-01	2027-01-20
1485	1	2026-09-01	2027-01-20
1486	2	2026-09-01	2027-01-20
1487	1	2026-09-01	2027-01-20
1488	2	2026-09-01	2027-01-20
1489	1	2026-09-01	2027-01-20
1490	2	2026-09-01	2027-01-20
1491	1	2026-09-01	2027-01-20
1492	2	2026-09-01	2027-01-20
1493	1	2026-09-01	2027-01-20
1494	2	2026-09-01	2027-01-20
1495	1	2026-09-01	2027-01-20
1496	2	2026-09-01	2027-01-20
1497	1	2026-09-01	2027-01-20
1498	2	2026-09-01	2027-01-20
1499	1	2026-09-01	2027-01-20
1500	2	2026-09-01	2027-01-20
1501	1	2026-09-01	2027-01-20
1502	2	2026-09-01	2027-01-20
1503	1	2026-09-01	2027-01-20
1504	2	2026-09-01	2027-01-20
1505	1	2026-09-01	2027-01-20
1506	2	2026-09-01	2027-01-20
1507	1	2026-09-01	2027-01-20
1508	2	2026-09-01	2027-01-20
1509	1	2026-09-01	2027-01-20
1510	2	2026-09-01	2027-01-20
1511	1	2026-09-01	2027-01-20
1512	2	2026-09-01	2027-01-20
1513	1	2026-09-01	2027-01-20
1514	2	2026-09-01	2027-01-20
1515	1	2026-09-01	2027-01-20
1516	2	2026-09-01	2027-01-20
1517	1	2026-09-01	2027-01-20
1518	2	2026-09-01	2027-01-20
1519	1	2026-09-01	2027-01-20
1520	2	2026-09-01	2027-01-20
1521	1	2026-09-01	2027-01-20
1522	2	2026-09-01	2027-01-20
1523	1	2026-09-01	2027-01-20
1524	2	2026-09-01	2027-01-20
1525	1	2026-09-01	2027-01-20
1526	2	2026-09-01	2027-01-20
1527	1	2026-09-01	2027-01-20
1528	2	2026-09-01	2027-01-20
1529	1	2026-09-01	2027-01-20
1530	2	2026-09-01	2027-01-20
1531	1	2026-09-01	2027-01-20
1532	2	2026-09-01	2027-01-20
1533	1	2026-09-01	2027-01-20
1534	2	2026-09-01	2027-01-20
1535	1	2026-09-01	2027-01-20
1536	2	2026-09-01	2027-01-20
1537	1	2026-09-01	2027-01-20
1538	2	2026-09-01	2027-01-20
1539	1	2026-09-01	2027-01-20
1540	2	2026-09-01	2027-01-20
1541	1	2026-09-01	2027-01-20
1542	2	2026-09-01	2027-01-20
1543	1	2026-09-01	2027-01-20
1544	2	2026-09-01	2027-01-20
1545	1	2026-09-01	2027-01-20
1546	2	2026-09-01	2027-01-20
1547	1	2026-09-01	2027-01-20
1548	2	2026-09-01	2027-01-20
1549	1	2026-09-01	2027-01-20
1550	2	2026-09-01	2027-01-20
1551	1	2026-09-01	2027-01-20
1552	2	2026-09-01	2027-01-20
1553	1	2026-09-01	2027-01-20
1554	2	2026-09-01	2027-01-20
1555	1	2026-09-01	2027-01-20
1556	2	2026-09-01	2027-01-20
1557	1	2026-09-01	2027-01-20
1558	2	2026-09-01	2027-01-20
1559	1	2026-09-01	2027-01-20
1560	2	2026-09-01	2027-01-20
1561	1	2026-09-01	2027-01-20
1562	2	2026-09-01	2027-01-20
1563	1	2026-09-01	2027-01-20
1564	2	2026-09-01	2027-01-20
1565	1	2026-09-01	2027-01-20
1566	2	2026-09-01	2027-01-20
1567	1	2026-09-01	2027-01-20
1568	2	2026-09-01	2027-01-20
1569	1	2026-09-01	2027-01-20
1570	2	2026-09-01	2027-01-20
1571	1	2026-09-01	2027-01-20
1572	2	2026-09-01	2027-01-20
1573	1	2026-09-01	2027-01-20
1574	2	2026-09-01	2027-01-20
1575	1	2026-09-01	2027-01-20
1576	2	2026-09-01	2027-01-20
1577	1	2026-09-01	2027-01-20
1578	2	2026-09-01	2027-01-20
1579	1	2026-09-01	2027-01-20
1580	2	2026-09-01	2027-01-20
1581	1	2026-09-01	2027-01-20
1582	2	2026-09-01	2027-01-20
1583	1	2026-09-01	2027-01-20
1584	2	2026-09-01	2027-01-20
1585	1	2026-09-01	2027-01-20
1586	2	2026-09-01	2027-01-20
1587	1	2026-09-01	2027-01-20
1588	2	2026-09-01	2027-01-20
1589	1	2026-09-01	2027-01-20
1590	2	2026-09-01	2027-01-20
1591	1	2026-09-01	2027-01-20
1592	2	2026-09-01	2027-01-20
1593	1	2026-09-01	2027-01-20
1594	2	2026-09-01	2027-01-20
1595	1	2026-09-01	2027-01-20
1596	2	2026-09-01	2027-01-20
1597	1	2026-09-01	2027-01-20
1598	2	2026-09-01	2027-01-20
1599	1	2026-09-01	2027-01-20
1600	2	2026-09-01	2027-01-20
1601	1	2026-09-01	2027-01-20
1602	2	2026-09-01	2027-01-20
1603	1	2026-09-01	2027-01-20
1604	2	2026-09-01	2027-01-20
1605	1	2026-09-01	2027-01-20
1606	2	2026-09-01	2027-01-20
1607	1	2026-09-01	2027-01-20
1608	2	2026-09-01	2027-01-20
1609	1	2026-09-01	2027-01-20
1610	2	2026-09-01	2027-01-20
1611	1	2026-09-01	2027-01-20
1612	2	2026-09-01	2027-01-20
1613	1	2026-09-01	2027-01-20
1614	2	2026-09-01	2027-01-20
1615	1	2026-09-01	2027-01-20
1616	2	2026-09-01	2027-01-20
1617	1	2026-09-01	2027-01-20
1618	2	2026-09-01	2027-01-20
1619	1	2026-09-01	2027-01-20
1620	2	2026-09-01	2027-01-20
1621	1	2026-09-01	2027-01-20
1622	2	2026-09-01	2027-01-20
1623	1	2026-09-01	2027-01-20
1624	2	2026-09-01	2027-01-20
1625	1	2026-09-01	2027-01-20
1626	2	2026-09-01	2027-01-20
1627	1	2026-09-01	2027-01-20
1628	2	2026-09-01	2027-01-20
1629	1	2026-09-01	2027-01-20
1630	2	2026-09-01	2027-01-20
1631	1	2026-09-01	2027-01-20
1632	2	2026-09-01	2027-01-20
1633	1	2026-09-01	2027-01-20
1634	2	2026-09-01	2027-01-20
1635	1	2026-09-01	2027-01-20
1636	2	2026-09-01	2027-01-20
1637	1	2026-09-01	2027-01-20
1638	2	2026-09-01	2027-01-20
1639	1	2026-09-01	2027-01-20
1640	2	2026-09-01	2027-01-20
1641	1	2026-09-01	2027-01-20
1642	2	2026-09-01	2027-01-20
1643	1	2026-09-01	2027-01-20
1644	2	2026-09-01	2027-01-20
1645	1	2026-09-01	2027-01-20
1646	2	2026-09-01	2027-01-20
1647	1	2026-09-01	2027-01-20
1648	2	2026-09-01	2027-01-20
1649	1	2026-09-01	2027-01-20
1650	2	2026-09-01	2027-01-20
1651	1	2026-09-01	2027-01-20
1652	2	2026-09-01	2027-01-20
1653	1	2026-09-01	2027-01-20
1654	2	2026-09-01	2027-01-20
1655	1	2026-09-01	2027-01-20
1656	2	2026-09-01	2027-01-20
1657	1	2026-09-01	2027-01-20
1658	2	2026-09-01	2027-01-20
1659	1	2026-09-01	2027-01-20
1660	2	2026-09-01	2027-01-20
1661	1	2026-09-01	2027-01-20
1662	2	2026-09-01	2027-01-20
1663	1	2026-09-01	2027-01-20
1664	2	2026-09-01	2027-01-20
1665	1	2026-09-01	2027-01-20
1666	2	2026-09-01	2027-01-20
1667	1	2026-09-01	2027-01-20
1668	2	2026-09-01	2027-01-20
1669	1	2026-09-01	2027-01-20
1670	2	2026-09-01	2027-01-20
1671	1	2026-09-01	2027-01-20
1672	2	2026-09-01	2027-01-20
1673	1	2026-09-01	2027-01-20
1674	2	2026-09-01	2027-01-20
1675	1	2026-09-01	2027-01-20
1676	2	2026-09-01	2027-01-20
1677	1	2026-09-01	2027-01-20
1678	2	2026-09-01	2027-01-20
1679	1	2026-09-01	2027-01-20
1680	2	2026-09-01	2027-01-20
1681	1	2026-09-01	2027-01-20
1682	2	2026-09-01	2027-01-20
1683	1	2026-09-01	2027-01-20
1684	2	2026-09-01	2027-01-20
1685	1	2026-09-01	2027-01-20
1686	2	2026-09-01	2027-01-20
1687	1	2026-09-01	2027-01-20
1688	2	2026-09-01	2027-01-20
1689	1	2026-09-01	2027-01-20
1690	2	2026-09-01	2027-01-20
1691	1	2026-09-01	2027-01-20
1692	2	2026-09-01	2027-01-20
1693	1	2026-09-01	2027-01-20
1694	2	2026-09-01	2027-01-20
1695	1	2026-09-01	2027-01-20
1696	2	2026-09-01	2027-01-20
1697	1	2026-09-01	2027-01-20
1698	2	2026-09-01	2027-01-20
1699	1	2026-09-01	2027-01-20
1700	2	2026-09-01	2027-01-20
1701	1	2026-09-01	2027-01-20
1702	2	2026-09-01	2027-01-20
1703	1	2026-09-01	2027-01-20
1704	2	2026-09-01	2027-01-20
1705	1	2026-09-01	2027-01-20
1706	2	2026-09-01	2027-01-20
1707	1	2026-09-01	2027-01-20
1708	2	2026-09-01	2027-01-20
1709	1	2026-09-01	2027-01-20
1710	2	2026-09-01	2027-01-20
1711	1	2026-09-01	2027-01-20
1712	2	2026-09-01	2027-01-20
1713	1	2026-09-01	2027-01-20
1714	2	2026-09-01	2027-01-20
1715	1	2026-09-01	2027-01-20
1716	2	2026-09-01	2027-01-20
1717	1	2026-09-01	2027-01-20
1718	2	2026-09-01	2027-01-20
1719	1	2026-09-01	2027-01-20
1720	2	2026-09-01	2027-01-20
1721	1	2026-09-01	2027-01-20
1722	2	2026-09-01	2027-01-20
1723	1	2026-09-01	2027-01-20
1724	2	2026-09-01	2027-01-20
1725	1	2026-09-01	2027-01-20
1726	2	2026-09-01	2027-01-20
1727	1	2026-09-01	2027-01-20
1728	2	2026-09-01	2027-01-20
1729	1	2026-09-01	2027-01-20
1730	2	2026-09-01	2027-01-20
1731	1	2026-09-01	2027-01-20
1732	2	2026-09-01	2027-01-20
1733	1	2026-09-01	2027-01-20
1734	2	2026-09-01	2027-01-20
1735	1	2026-09-01	2027-01-20
1736	2	2026-09-01	2027-01-20
1737	1	2026-09-01	2027-01-20
1738	2	2026-09-01	2027-01-20
1739	1	2026-09-01	2027-01-20
1740	2	2026-09-01	2027-01-20
1741	1	2026-09-01	2027-01-20
1742	2	2026-09-01	2027-01-20
1743	1	2026-09-01	2027-01-20
1744	2	2026-09-01	2027-01-20
1745	1	2026-09-01	2027-01-20
1746	2	2026-09-01	2027-01-20
1747	1	2026-09-01	2027-01-20
1748	2	2026-09-01	2027-01-20
1749	1	2026-09-01	2027-01-20
1750	2	2026-09-01	2027-01-20
1751	1	2026-09-01	2027-01-20
1752	2	2026-09-01	2027-01-20
1753	1	2026-09-01	2027-01-20
1754	2	2026-09-01	2027-01-20
1755	1	2026-09-01	2027-01-20
1756	2	2026-09-01	2027-01-20
1757	1	2026-09-01	2027-01-20
1758	2	2026-09-01	2027-01-20
1759	1	2026-09-01	2027-01-20
1760	2	2026-09-01	2027-01-20
1761	1	2026-09-01	2027-01-20
1762	2	2026-09-01	2027-01-20
1763	1	2026-09-01	2027-01-20
1764	2	2026-09-01	2027-01-20
1765	1	2026-09-01	2027-01-20
1766	2	2026-09-01	2027-01-20
1767	1	2026-09-01	2027-01-20
1768	2	2026-09-01	2027-01-20
1769	1	2026-09-01	2027-01-20
1770	2	2026-09-01	2027-01-20
1771	1	2026-09-01	2027-01-20
1772	2	2026-09-01	2027-01-20
1773	1	2026-09-01	2027-01-20
1774	2	2026-09-01	2027-01-20
1775	1	2026-09-01	2027-01-20
1776	2	2026-09-01	2027-01-20
1777	1	2026-09-01	2027-01-20
1778	2	2026-09-01	2027-01-20
1779	1	2026-09-01	2027-01-20
1780	2	2026-09-01	2027-01-20
1781	1	2026-09-01	2027-01-20
1782	2	2026-09-01	2027-01-20
1783	1	2026-09-01	2027-01-20
1784	2	2026-09-01	2027-01-20
1785	1	2026-09-01	2027-01-20
1786	2	2026-09-01	2027-01-20
1787	1	2026-09-01	2027-01-20
1788	2	2026-09-01	2027-01-20
1789	1	2026-09-01	2027-01-20
1790	2	2026-09-01	2027-01-20
1791	1	2026-09-01	2027-01-20
1792	2	2026-09-01	2027-01-20
1793	1	2026-09-01	2027-01-20
1794	2	2026-09-01	2027-01-20
1795	1	2026-09-01	2027-01-20
1796	2	2026-09-01	2027-01-20
1797	1	2026-09-01	2027-01-20
1798	2	2026-09-01	2027-01-20
1799	1	2026-09-01	2027-01-20
1800	2	2026-09-01	2027-01-20
1801	1	2026-09-01	2027-01-20
1802	2	2026-09-01	2027-01-20
1803	1	2026-09-01	2027-01-20
1804	2	2026-09-01	2027-01-20
1805	1	2026-09-01	2027-01-20
1806	2	2026-09-01	2027-01-20
1807	1	2026-09-01	2027-01-20
1808	2	2026-09-01	2027-01-20
1809	1	2026-09-01	2027-01-20
1810	2	2026-09-01	2027-01-20
1811	1	2026-09-01	2027-01-20
1812	2	2026-09-01	2027-01-20
1813	1	2026-09-01	2027-01-20
1814	2	2026-09-01	2027-01-20
1815	1	2026-09-01	2027-01-20
1816	2	2026-09-01	2027-01-20
1817	1	2026-09-01	2027-01-20
1818	2	2026-09-01	2027-01-20
1819	1	2026-09-01	2027-01-20
1820	2	2026-09-01	2027-01-20
1821	1	2026-09-01	2027-01-20
1822	2	2026-09-01	2027-01-20
1823	1	2026-09-01	2027-01-20
1824	2	2026-09-01	2027-01-20
1825	1	2026-09-01	2027-01-20
1826	2	2026-09-01	2027-01-20
1827	1	2026-09-01	2027-01-20
1828	2	2026-09-01	2027-01-20
1829	1	2026-09-01	2027-01-20
1830	2	2026-09-01	2027-01-20
1831	1	2026-09-01	2027-01-20
1832	2	2026-09-01	2027-01-20
1833	1	2026-09-01	2027-01-20
1834	2	2026-09-01	2027-01-20
1835	1	2026-09-01	2027-01-20
1836	2	2026-09-01	2027-01-20
1837	1	2026-09-01	2027-01-20
1838	2	2026-09-01	2027-01-20
1839	1	2026-09-01	2027-01-20
1840	2	2026-09-01	2027-01-20
1841	1	2026-09-01	2027-01-20
1842	2	2026-09-01	2027-01-20
1843	1	2026-09-01	2027-01-20
1844	2	2026-09-01	2027-01-20
1845	1	2026-09-01	2027-01-20
1846	2	2026-09-01	2027-01-20
1847	1	2026-09-01	2027-01-20
1848	2	2026-09-01	2027-01-20
1849	1	2026-09-01	2027-01-20
1850	2	2026-09-01	2027-01-20
1851	1	2026-09-01	2027-01-20
1852	2	2026-09-01	2027-01-20
1853	1	2026-09-01	2027-01-20
1854	2	2026-09-01	2027-01-20
1855	1	2026-09-01	2027-01-20
1856	2	2026-09-01	2027-01-20
1857	1	2026-09-01	2027-01-20
1858	2	2026-09-01	2027-01-20
1859	1	2026-09-01	2027-01-20
1860	2	2026-09-01	2027-01-20
1861	1	2026-09-01	2027-01-20
1862	2	2026-09-01	2027-01-20
1863	1	2026-09-01	2027-01-20
1864	2	2026-09-01	2027-01-20
1865	1	2026-09-01	2027-01-20
1866	2	2026-09-01	2027-01-20
1867	1	2026-09-01	2027-01-20
1868	2	2026-09-01	2027-01-20
1869	1	2026-09-01	2027-01-20
1870	2	2026-09-01	2027-01-20
1871	1	2026-09-01	2027-01-20
1872	2	2026-09-01	2027-01-20
1873	1	2026-09-01	2027-01-20
1874	2	2026-09-01	2027-01-20
1875	1	2026-09-01	2027-01-20
1876	2	2026-09-01	2027-01-20
1877	1	2026-09-01	2027-01-20
1878	2	2026-09-01	2027-01-20
1879	1	2026-09-01	2027-01-20
1880	2	2026-09-01	2027-01-20
1881	1	2026-09-01	2027-01-20
1882	2	2026-09-01	2027-01-20
1883	1	2026-09-01	2027-01-20
1884	2	2026-09-01	2027-01-20
1885	1	2026-09-01	2027-01-20
1886	2	2026-09-01	2027-01-20
1887	1	2026-09-01	2027-01-20
1888	2	2026-09-01	2027-01-20
1889	1	2026-09-01	2027-01-20
1890	2	2026-09-01	2027-01-20
1891	1	2026-09-01	2027-01-20
1892	2	2026-09-01	2027-01-20
1893	1	2026-09-01	2027-01-20
1894	2	2026-09-01	2027-01-20
1895	1	2026-09-01	2027-01-20
1896	2	2026-09-01	2027-01-20
1897	1	2026-09-01	2027-01-20
1898	2	2026-09-01	2027-01-20
1899	1	2026-09-01	2027-01-20
1900	2	2026-09-01	2027-01-20
1901	1	2026-09-01	2027-01-20
1902	2	2026-09-01	2027-01-20
1903	1	2026-09-01	2027-01-20
1904	2	2026-09-01	2027-01-20
1905	1	2026-09-01	2027-01-20
1906	2	2026-09-01	2027-01-20
1907	1	2026-09-01	2027-01-20
1908	2	2026-09-01	2027-01-20
1909	1	2026-09-01	2027-01-20
1910	2	2026-09-01	2027-01-20
1911	1	2026-09-01	2027-01-20
1912	2	2026-09-01	2027-01-20
1913	1	2026-09-01	2027-01-20
1914	2	2026-09-01	2027-01-20
1915	1	2026-09-01	2027-01-20
1916	2	2026-09-01	2027-01-20
1917	1	2026-09-01	2027-01-20
1918	2	2026-09-01	2027-01-20
1919	1	2026-09-01	2027-01-20
1920	2	2026-09-01	2027-01-20
1921	1	2026-09-01	2027-01-20
1922	2	2026-09-01	2027-01-20
1923	1	2026-09-01	2027-01-20
1924	2	2026-09-01	2027-01-20
1925	1	2026-09-01	2027-01-20
1926	2	2026-09-01	2027-01-20
1927	1	2026-09-01	2027-01-20
1928	2	2026-09-01	2027-01-20
1929	1	2026-09-01	2027-01-20
1930	2	2026-09-01	2027-01-20
1931	1	2026-09-01	2027-01-20
1932	2	2026-09-01	2027-01-20
1933	1	2026-09-01	2027-01-20
1934	2	2026-09-01	2027-01-20
1935	1	2026-09-01	2027-01-20
1936	2	2026-09-01	2027-01-20
1937	1	2026-09-01	2027-01-20
1938	2	2026-09-01	2027-01-20
1939	1	2026-09-01	2027-01-20
1940	2	2026-09-01	2027-01-20
1941	1	2026-09-01	2027-01-20
1942	2	2026-09-01	2027-01-20
1943	1	2026-09-01	2027-01-20
1944	2	2026-09-01	2027-01-20
1945	1	2026-09-01	2027-01-20
1946	2	2026-09-01	2027-01-20
1947	1	2026-09-01	2027-01-20
1948	2	2026-09-01	2027-01-20
1949	1	2026-09-01	2027-01-20
1950	2	2026-09-01	2027-01-20
1951	1	2026-09-01	2027-01-20
1952	2	2026-09-01	2027-01-20
1953	1	2026-09-01	2027-01-20
1954	2	2026-09-01	2027-01-20
1955	1	2026-09-01	2027-01-20
1956	2	2026-09-01	2027-01-20
1957	1	2026-09-01	2027-01-20
1958	2	2026-09-01	2027-01-20
1959	1	2026-09-01	2027-01-20
1960	2	2026-09-01	2027-01-20
1961	1	2026-09-01	2027-01-20
1962	2	2026-09-01	2027-01-20
1963	1	2026-09-01	2027-01-20
1964	2	2026-09-01	2027-01-20
1965	1	2026-09-01	2027-01-20
1966	2	2026-09-01	2027-01-20
1967	1	2026-09-01	2027-01-20
1968	2	2026-09-01	2027-01-20
1969	1	2026-09-01	2027-01-20
1970	2	2026-09-01	2027-01-20
1971	1	2026-09-01	2027-01-20
1972	2	2026-09-01	2027-01-20
1973	1	2026-09-01	2027-01-20
1974	2	2026-09-01	2027-01-20
1975	1	2026-09-01	2027-01-20
1976	2	2026-09-01	2027-01-20
1977	1	2026-09-01	2027-01-20
1978	2	2026-09-01	2027-01-20
1979	1	2026-09-01	2027-01-20
1980	2	2026-09-01	2027-01-20
1981	1	2026-09-01	2027-01-20
1982	2	2026-09-01	2027-01-20
1983	1	2026-09-01	2027-01-20
1984	2	2026-09-01	2027-01-20
1985	1	2026-09-01	2027-01-20
1986	2	2026-09-01	2027-01-20
1987	1	2026-09-01	2027-01-20
1988	2	2026-09-01	2027-01-20
1989	1	2026-09-01	2027-01-20
1990	2	2026-09-01	2027-01-20
1991	1	2026-09-01	2027-01-20
1992	2	2026-09-01	2027-01-20
1993	1	2026-09-01	2027-01-20
1994	2	2026-09-01	2027-01-20
1995	1	2026-09-01	2027-01-20
1996	2	2026-09-01	2027-01-20
1997	1	2026-09-01	2027-01-20
1998	2	2026-09-01	2027-01-20
1999	1	2026-09-01	2027-01-20
2000	2	2026-09-01	2027-01-20
2001	1	2026-09-01	2027-01-20
2002	2	2026-09-01	2027-01-20
2003	1	2026-09-01	2027-01-20
2004	2	2026-09-01	2027-01-20
2005	1	2026-09-01	2027-01-20
2006	2	2026-09-01	2027-01-20
2007	1	2026-09-01	2027-01-20
2008	2	2026-09-01	2027-01-20
2009	1	2026-09-01	2027-01-20
2010	2	2026-09-01	2027-01-20
2011	1	2026-09-01	2027-01-20
2012	2	2026-09-01	2027-01-20
2013	1	2026-09-01	2027-01-20
2014	2	2026-09-01	2027-01-20
2015	1	2026-09-01	2027-01-20
2016	2	2026-09-01	2027-01-20
2017	1	2026-09-01	2027-01-20
2018	2	2026-09-01	2027-01-20
2019	1	2026-09-01	2027-01-20
2020	2	2026-09-01	2027-01-20
2021	1	2026-09-01	2027-01-20
2022	2	2026-09-01	2027-01-20
2023	1	2026-09-01	2027-01-20
2024	2	2026-09-01	2027-01-20
2025	1	2026-09-01	2027-01-20
2026	2	2026-09-01	2027-01-20
2027	1	2026-09-01	2027-01-20
2028	2	2026-09-01	2027-01-20
2029	1	2026-09-01	2027-01-20
2030	2	2026-09-01	2027-01-20
2031	1	2026-09-01	2027-01-20
2032	2	2026-09-01	2027-01-20
2033	1	2026-09-01	2027-01-20
2034	2	2026-09-01	2027-01-20
2035	1	2026-09-01	2027-01-20
2036	2	2026-09-01	2027-01-20
2037	1	2026-09-01	2027-01-20
2038	2	2026-09-01	2027-01-20
2039	1	2026-09-01	2027-01-20
2040	2	2026-09-01	2027-01-20
2041	1	2026-09-01	2027-01-20
2042	2	2026-09-01	2027-01-20
2043	1	2026-09-01	2027-01-20
2044	2	2026-09-01	2027-01-20
2045	1	2026-09-01	2027-01-20
2046	2	2026-09-01	2027-01-20
2047	1	2026-09-01	2027-01-20
2048	2	2026-09-01	2027-01-20
2049	1	2026-09-01	2027-01-20
2050	2	2026-09-01	2027-01-20
2051	1	2026-09-01	2027-01-20
2052	2	2026-09-01	2027-01-20
2053	1	2026-09-01	2027-01-20
2054	2	2026-09-01	2027-01-20
2055	1	2026-09-01	2027-01-20
2056	2	2026-09-01	2027-01-20
2057	1	2026-09-01	2027-01-20
2058	2	2026-09-01	2027-01-20
2059	1	2026-09-01	2027-01-20
2060	2	2026-09-01	2027-01-20
2061	1	2026-09-01	2027-01-20
2062	2	2026-09-01	2027-01-20
2063	1	2026-09-01	2027-01-20
2064	2	2026-09-01	2027-01-20
2065	1	2026-09-01	2027-01-20
2066	2	2026-09-01	2027-01-20
2067	1	2026-09-01	2027-01-20
2068	2	2026-09-01	2027-01-20
2069	1	2026-09-01	2027-01-20
2070	2	2026-09-01	2027-01-20
2071	1	2026-09-01	2027-01-20
2072	2	2026-09-01	2027-01-20
2073	1	2026-09-01	2027-01-20
2074	2	2026-09-01	2027-01-20
2075	1	2026-09-01	2027-01-20
2076	2	2026-09-01	2027-01-20
2077	1	2026-09-01	2027-01-20
2078	2	2026-09-01	2027-01-20
2079	1	2026-09-01	2027-01-20
2080	2	2026-09-01	2027-01-20
2081	1	2026-09-01	2027-01-20
2082	2	2026-09-01	2027-01-20
2083	1	2026-09-01	2027-01-20
2084	2	2026-09-01	2027-01-20
2085	1	2026-09-01	2027-01-20
2086	2	2026-09-01	2027-01-20
2087	1	2026-09-01	2027-01-20
2088	2	2026-09-01	2027-01-20
2089	1	2026-09-01	2027-01-20
2090	2	2026-09-01	2027-01-20
2091	1	2026-09-01	2027-01-20
2092	2	2026-09-01	2027-01-20
2093	1	2026-09-01	2027-01-20
2094	2	2026-09-01	2027-01-20
2095	1	2026-09-01	2027-01-20
2096	2	2026-09-01	2027-01-20
2097	1	2026-09-01	2027-01-20
2098	2	2026-09-01	2027-01-20
2099	1	2026-09-01	2027-01-20
2100	2	2026-09-01	2027-01-20
2101	1	2026-09-01	2027-01-20
2102	2	2026-09-01	2027-01-20
2103	1	2026-09-01	2027-01-20
2104	2	2026-09-01	2027-01-20
2105	1	2026-09-01	2027-01-20
2106	2	2026-09-01	2027-01-20
2107	1	2026-09-01	2027-01-20
2108	2	2026-09-01	2027-01-20
2109	1	2026-09-01	2027-01-20
2110	2	2026-09-01	2027-01-20
2111	1	2026-09-01	2027-01-20
2112	2	2026-09-01	2027-01-20
2113	1	2026-09-01	2027-01-20
2114	2	2026-09-01	2027-01-20
2115	1	2026-09-01	2027-01-20
2116	2	2026-09-01	2027-01-20
2117	1	2026-09-01	2027-01-20
2118	2	2026-09-01	2027-01-20
2119	1	2026-09-01	2027-01-20
2120	2	2026-09-01	2027-01-20
2121	1	2026-09-01	2027-01-20
2122	2	2026-09-01	2027-01-20
2123	1	2026-09-01	2027-01-20
2124	2	2026-09-01	2027-01-20
2125	1	2026-09-01	2027-01-20
2126	2	2026-09-01	2027-01-20
2127	1	2026-09-01	2027-01-20
2128	2	2026-09-01	2027-01-20
2129	1	2026-09-01	2027-01-20
2130	2	2026-09-01	2027-01-20
2131	1	2026-09-01	2027-01-20
2132	2	2026-09-01	2027-01-20
2133	1	2026-09-01	2027-01-20
2134	2	2026-09-01	2027-01-20
2135	1	2026-09-01	2027-01-20
2136	2	2026-09-01	2027-01-20
2137	1	2026-09-01	2027-01-20
2138	2	2026-09-01	2027-01-20
2139	1	2026-09-01	2027-01-20
2140	2	2026-09-01	2027-01-20
2141	1	2026-09-01	2027-01-20
2142	2	2026-09-01	2027-01-20
2143	1	2026-09-01	2027-01-20
2144	2	2026-09-01	2027-01-20
2145	1	2026-09-01	2027-01-20
2146	2	2026-09-01	2027-01-20
2147	1	2026-09-01	2027-01-20
2148	2	2026-09-01	2027-01-20
2149	1	2026-09-01	2027-01-20
2150	2	2026-09-01	2027-01-20
2151	1	2026-09-01	2027-01-20
2152	2	2026-09-01	2027-01-20
2153	1	2026-09-01	2027-01-20
2154	2	2026-09-01	2027-01-20
2155	1	2026-09-01	2027-01-20
2156	2	2026-09-01	2027-01-20
2157	1	2026-09-01	2027-01-20
2158	2	2026-09-01	2027-01-20
2159	1	2026-09-01	2027-01-20
2160	2	2026-09-01	2027-01-20
2161	1	2026-09-01	2027-01-20
2162	2	2026-09-01	2027-01-20
2163	1	2026-09-01	2027-01-20
2164	2	2026-09-01	2027-01-20
2165	1	2026-09-01	2027-01-20
2166	2	2026-09-01	2027-01-20
2167	1	2026-09-01	2027-01-20
2168	2	2026-09-01	2027-01-20
2169	1	2026-09-01	2027-01-20
2170	2	2026-09-01	2027-01-20
2171	1	2026-09-01	2027-01-20
2172	2	2026-09-01	2027-01-20
2173	1	2026-09-01	2027-01-20
2174	2	2026-09-01	2027-01-20
2175	1	2026-09-01	2027-01-20
2176	2	2026-09-01	2027-01-20
2177	1	2026-09-01	2027-01-20
2178	2	2026-09-01	2027-01-20
2179	1	2026-09-01	2027-01-20
2180	2	2026-09-01	2027-01-20
2181	1	2026-09-01	2027-01-20
2182	2	2026-09-01	2027-01-20
2183	1	2026-09-01	2027-01-20
2184	2	2026-09-01	2027-01-20
2185	1	2026-09-01	2027-01-20
2186	2	2026-09-01	2027-01-20
2187	1	2026-09-01	2027-01-20
2188	2	2026-09-01	2027-01-20
2189	1	2026-09-01	2027-01-20
2190	2	2026-09-01	2027-01-20
2191	1	2026-09-01	2027-01-20
2192	2	2026-09-01	2027-01-20
2193	1	2026-09-01	2027-01-20
2194	2	2026-09-01	2027-01-20
2195	1	2026-09-01	2027-01-20
2196	2	2026-09-01	2027-01-20
2197	1	2026-09-01	2027-01-20
2198	2	2026-09-01	2027-01-20
2199	1	2026-09-01	2027-01-20
2200	2	2026-09-01	2027-01-20
2201	1	2026-09-01	2027-01-20
2202	2	2026-09-01	2027-01-20
2203	1	2026-09-01	2027-01-20
2204	2	2026-09-01	2027-01-20
2205	1	2026-09-01	2027-01-20
2206	2	2026-09-01	2027-01-20
2207	1	2026-09-01	2027-01-20
2208	2	2026-09-01	2027-01-20
2209	1	2026-09-01	2027-01-20
2210	2	2026-09-01	2027-01-20
2211	1	2026-09-01	2027-01-20
2212	2	2026-09-01	2027-01-20
2213	1	2026-09-01	2027-01-20
2214	2	2026-09-01	2027-01-20
2215	1	2026-09-01	2027-01-20
2216	2	2026-09-01	2027-01-20
2217	1	2026-09-01	2027-01-20
2218	2	2026-09-01	2027-01-20
2219	1	2026-09-01	2027-01-20
2220	2	2026-09-01	2027-01-20
2221	1	2026-09-01	2027-01-20
2222	2	2026-09-01	2027-01-20
2223	1	2026-09-01	2027-01-20
2224	2	2026-09-01	2027-01-20
2225	1	2026-09-01	2027-01-20
2226	2	2026-09-01	2027-01-20
2227	1	2026-09-01	2027-01-20
2228	2	2026-09-01	2027-01-20
2229	1	2026-09-01	2027-01-20
2230	2	2026-09-01	2027-01-20
2231	1	2026-09-01	2027-01-20
2232	2	2026-09-01	2027-01-20
2233	1	2026-09-01	2027-01-20
2234	2	2026-09-01	2027-01-20
2235	1	2026-09-01	2027-01-20
2236	2	2026-09-01	2027-01-20
2237	1	2026-09-01	2027-01-20
2238	2	2026-09-01	2027-01-20
2239	1	2026-09-01	2027-01-20
2240	2	2026-09-01	2027-01-20
2241	1	2026-09-01	2027-01-20
2242	2	2026-09-01	2027-01-20
2243	1	2026-09-01	2027-01-20
2244	2	2026-09-01	2027-01-20
2245	1	2026-09-01	2027-01-20
2246	2	2026-09-01	2027-01-20
2247	1	2026-09-01	2027-01-20
2248	2	2026-09-01	2027-01-20
2249	1	2026-09-01	2027-01-20
2250	2	2026-09-01	2027-01-20
2251	1	2026-09-01	2027-01-20
2252	2	2026-09-01	2027-01-20
2253	1	2026-09-01	2027-01-20
2254	2	2026-09-01	2027-01-20
2255	1	2026-09-01	2027-01-20
2256	2	2026-09-01	2027-01-20
2257	1	2026-09-01	2027-01-20
2258	2	2026-09-01	2027-01-20
2259	1	2026-09-01	2027-01-20
2260	2	2026-09-01	2027-01-20
2261	1	2026-09-01	2027-01-20
2262	2	2026-09-01	2027-01-20
2263	1	2026-09-01	2027-01-20
2264	2	2026-09-01	2027-01-20
2265	1	2026-09-01	2027-01-20
2266	2	2026-09-01	2027-01-20
2267	1	2026-09-01	2027-01-20
2268	2	2026-09-01	2027-01-20
2269	1	2026-09-01	2027-01-20
2270	2	2026-09-01	2027-01-20
2271	1	2026-09-01	2027-01-20
2272	2	2026-09-01	2027-01-20
2273	1	2026-09-01	2027-01-20
2274	2	2026-09-01	2027-01-20
2275	1	2026-09-01	2027-01-20
2276	2	2026-09-01	2027-01-20
2277	1	2026-09-01	2027-01-20
2278	2	2026-09-01	2027-01-20
2279	1	2026-09-01	2027-01-20
2280	2	2026-09-01	2027-01-20
2281	1	2026-09-01	2027-01-20
2282	2	2026-09-01	2027-01-20
2283	1	2026-09-01	2027-01-20
2284	2	2026-09-01	2027-01-20
2285	1	2026-09-01	2027-01-20
2286	2	2026-09-01	2027-01-20
2287	1	2026-09-01	2027-01-20
2288	2	2026-09-01	2027-01-20
2289	1	2026-09-01	2027-01-20
2290	2	2026-09-01	2027-01-20
2291	1	2026-09-01	2027-01-20
2292	2	2026-09-01	2027-01-20
2293	1	2026-09-01	2027-01-20
2294	2	2026-09-01	2027-01-20
2295	1	2026-09-01	2027-01-20
2296	2	2026-09-01	2027-01-20
2297	1	2026-09-01	2027-01-20
2298	2	2026-09-01	2027-01-20
2299	1	2026-09-01	2027-01-20
2300	2	2026-09-01	2027-01-20
2301	1	2026-09-01	2027-01-20
2302	2	2026-09-01	2027-01-20
2303	1	2026-09-01	2027-01-20
2304	2	2026-09-01	2027-01-20
2305	1	2026-09-01	2027-01-20
2306	2	2026-09-01	2027-01-20
2307	1	2026-09-01	2027-01-20
2308	2	2026-09-01	2027-01-20
2309	1	2026-09-01	2027-01-20
2310	2	2026-09-01	2027-01-20
2311	1	2026-09-01	2027-01-20
2312	2	2026-09-01	2027-01-20
2313	1	2026-09-01	2027-01-20
2314	2	2026-09-01	2027-01-20
2315	1	2026-09-01	2027-01-20
2316	2	2026-09-01	2027-01-20
2317	1	2026-09-01	2027-01-20
2318	2	2026-09-01	2027-01-20
2319	1	2026-09-01	2027-01-20
2320	2	2026-09-01	2027-01-20
2321	1	2026-09-01	2027-01-20
2322	2	2026-09-01	2027-01-20
2323	1	2026-09-01	2027-01-20
2324	2	2026-09-01	2027-01-20
2325	1	2026-09-01	2027-01-20
2326	2	2026-09-01	2027-01-20
2327	1	2026-09-01	2027-01-20
2328	2	2026-09-01	2027-01-20
2329	1	2026-09-01	2027-01-20
2330	2	2026-09-01	2027-01-20
2331	1	2026-09-01	2027-01-20
2332	2	2026-09-01	2027-01-20
2333	1	2026-09-01	2027-01-20
2334	2	2026-09-01	2027-01-20
2335	1	2026-09-01	2027-01-20
2336	2	2026-09-01	2027-01-20
2337	1	2026-09-01	2027-01-20
2338	2	2026-09-01	2027-01-20
2339	1	2026-09-01	2027-01-20
2340	2	2026-09-01	2027-01-20
2341	1	2026-09-01	2027-01-20
2342	2	2026-09-01	2027-01-20
2343	1	2026-09-01	2027-01-20
2344	2	2026-09-01	2027-01-20
2345	1	2026-09-01	2027-01-20
2346	2	2026-09-01	2027-01-20
2347	1	2026-09-01	2027-01-20
2348	2	2026-09-01	2027-01-20
2349	1	2026-09-01	2027-01-20
2350	2	2026-09-01	2027-01-20
2351	1	2026-09-01	2027-01-20
2352	2	2026-09-01	2027-01-20
2353	1	2026-09-01	2027-01-20
2354	2	2026-09-01	2027-01-20
2355	1	2026-09-01	2027-01-20
2356	2	2026-09-01	2027-01-20
2357	1	2026-09-01	2027-01-20
2358	2	2026-09-01	2027-01-20
2359	1	2026-09-01	2027-01-20
2360	2	2026-09-01	2027-01-20
2361	1	2026-09-01	2027-01-20
2362	2	2026-09-01	2027-01-20
2363	1	2026-09-01	2027-01-20
2364	2	2026-09-01	2027-01-20
2365	1	2026-09-01	2027-01-20
2366	2	2026-09-01	2027-01-20
2367	1	2026-09-01	2027-01-20
2368	2	2026-09-01	2027-01-20
2369	1	2026-09-01	2027-01-20
2370	2	2026-09-01	2027-01-20
2371	1	2026-09-01	2027-01-20
2372	2	2026-09-01	2027-01-20
2373	1	2026-09-01	2027-01-20
2374	2	2026-09-01	2027-01-20
2375	1	2026-09-01	2027-01-20
2376	2	2026-09-01	2027-01-20
2377	1	2026-09-01	2027-01-20
2378	2	2026-09-01	2027-01-20
2379	1	2026-09-01	2027-01-20
2380	2	2026-09-01	2027-01-20
2381	1	2026-09-01	2027-01-20
2382	2	2026-09-01	2027-01-20
2383	1	2026-09-01	2027-01-20
2384	2	2026-09-01	2027-01-20
2385	1	2026-09-01	2027-01-20
2386	2	2026-09-01	2027-01-20
2387	1	2026-09-01	2027-01-20
2388	2	2026-09-01	2027-01-20
2389	1	2026-09-01	2027-01-20
2390	2	2026-09-01	2027-01-20
2391	1	2026-09-01	2027-01-20
2392	2	2026-09-01	2027-01-20
2393	1	2026-09-01	2027-01-20
2394	2	2026-09-01	2027-01-20
2395	1	2026-09-01	2027-01-20
2396	2	2026-09-01	2027-01-20
2397	1	2026-09-01	2027-01-20
2398	2	2026-09-01	2027-01-20
2399	1	2026-09-01	2027-01-20
2400	2	2026-09-01	2027-01-20
2401	1	2026-09-01	2027-01-20
2402	2	2026-09-01	2027-01-20
2403	1	2026-09-01	2027-01-20
2404	2	2026-09-01	2027-01-20
2405	1	2026-09-01	2027-01-20
2406	2	2026-09-01	2027-01-20
2407	1	2026-09-01	2027-01-20
2408	2	2026-09-01	2027-01-20
2409	1	2026-09-01	2027-01-20
2410	2	2026-09-01	2027-01-20
2411	1	2026-09-01	2027-01-20
2412	2	2026-09-01	2027-01-20
2413	1	2026-09-01	2027-01-20
2414	2	2026-09-01	2027-01-20
2415	1	2026-09-01	2027-01-20
2416	2	2026-09-01	2027-01-20
2417	1	2026-09-01	2027-01-20
2418	2	2026-09-01	2027-01-20
2419	1	2026-09-01	2027-01-20
2420	2	2026-09-01	2027-01-20
2421	1	2026-09-01	2027-01-20
2422	2	2026-09-01	2027-01-20
2423	1	2026-09-01	2027-01-20
2424	2	2026-09-01	2027-01-20
2425	1	2026-09-01	2027-01-20
2426	2	2026-09-01	2027-01-20
2427	1	2026-09-01	2027-01-20
2428	2	2026-09-01	2027-01-20
2429	1	2026-09-01	2027-01-20
2430	2	2026-09-01	2027-01-20
2431	1	2026-09-01	2027-01-20
2432	2	2026-09-01	2027-01-20
2433	1	2026-09-01	2027-01-20
2434	2	2026-09-01	2027-01-20
2435	1	2026-09-01	2027-01-20
2436	2	2026-09-01	2027-01-20
2437	1	2026-09-01	2027-01-20
2438	2	2026-09-01	2027-01-20
2439	1	2026-09-01	2027-01-20
2440	2	2026-09-01	2027-01-20
2441	1	2026-09-01	2027-01-20
2442	2	2026-09-01	2027-01-20
2443	1	2026-09-01	2027-01-20
2444	2	2026-09-01	2027-01-20
2445	1	2026-09-01	2027-01-20
2446	2	2026-09-01	2027-01-20
2447	1	2026-09-01	2027-01-20
2448	2	2026-09-01	2027-01-20
2449	1	2026-09-01	2027-01-20
2450	2	2026-09-01	2027-01-20
2451	1	2026-09-01	2027-01-20
2452	2	2026-09-01	2027-01-20
2453	1	2026-09-01	2027-01-20
2454	2	2026-09-01	2027-01-20
2455	1	2026-09-01	2027-01-20
2456	2	2026-09-01	2027-01-20
2457	1	2026-09-01	2027-01-20
2458	2	2026-09-01	2027-01-20
2459	1	2026-09-01	2027-01-20
2460	2	2026-09-01	2027-01-20
2461	1	2026-09-01	2027-01-20
2462	2	2026-09-01	2027-01-20
2463	1	2026-09-01	2027-01-20
2464	2	2026-09-01	2027-01-20
2465	1	2026-09-01	2027-01-20
2466	2	2026-09-01	2027-01-20
2467	1	2026-09-01	2027-01-20
2468	2	2026-09-01	2027-01-20
2469	1	2026-09-01	2027-01-20
2470	2	2026-09-01	2027-01-20
2471	1	2026-09-01	2027-01-20
2472	2	2026-09-01	2027-01-20
2473	1	2026-09-01	2027-01-20
2474	2	2026-09-01	2027-01-20
2475	1	2026-09-01	2027-01-20
2476	2	2026-09-01	2027-01-20
2477	1	2026-09-01	2027-01-20
2478	2	2026-09-01	2027-01-20
2479	1	2026-09-01	2027-01-20
2480	2	2026-09-01	2027-01-20
2481	1	2026-09-01	2027-01-20
2482	2	2026-09-01	2027-01-20
2483	1	2026-09-01	2027-01-20
2484	2	2026-09-01	2027-01-20
2485	1	2026-09-01	2027-01-20
2486	2	2026-09-01	2027-01-20
2487	1	2026-09-01	2027-01-20
2488	2	2026-09-01	2027-01-20
2489	1	2026-09-01	2027-01-20
2490	2	2026-09-01	2027-01-20
2491	1	2026-09-01	2027-01-20
2492	2	2026-09-01	2027-01-20
2493	1	2026-09-01	2027-01-20
2494	2	2026-09-01	2027-01-20
2495	1	2026-09-01	2027-01-20
2496	2	2026-09-01	2027-01-20
2497	1	2026-09-01	2027-01-20
2498	2	2026-09-01	2027-01-20
2499	1	2026-09-01	2027-01-20
2500	2	2026-09-01	2027-01-20
2501	1	2026-09-01	2027-01-20
2502	2	2026-09-01	2027-01-20
2503	1	2026-09-01	2027-01-20
2504	2	2026-09-01	2027-01-20
2505	1	2026-09-01	2027-01-20
2506	2	2026-09-01	2027-01-20
2507	1	2026-09-01	2027-01-20
2508	2	2026-09-01	2027-01-20
2509	1	2026-09-01	2027-01-20
2510	2	2026-09-01	2027-01-20
2511	1	2026-09-01	2027-01-20
2512	2	2026-09-01	2027-01-20
2513	1	2026-09-01	2027-01-20
2514	2	2026-09-01	2027-01-20
2515	1	2026-09-01	2027-01-20
2516	2	2026-09-01	2027-01-20
2517	1	2026-09-01	2027-01-20
2518	2	2026-09-01	2027-01-20
2519	1	2026-09-01	2027-01-20
2520	2	2026-09-01	2027-01-20
2521	1	2026-09-01	2027-01-20
2522	2	2026-09-01	2027-01-20
2523	1	2026-09-01	2027-01-20
2524	2	2026-09-01	2027-01-20
2525	1	2026-09-01	2027-01-20
2526	2	2026-09-01	2027-01-20
2527	1	2026-09-01	2027-01-20
2528	2	2026-09-01	2027-01-20
2529	1	2026-09-01	2027-01-20
2530	2	2026-09-01	2027-01-20
2531	1	2026-09-01	2027-01-20
2532	2	2026-09-01	2027-01-20
2533	1	2026-09-01	2027-01-20
2534	2	2026-09-01	2027-01-20
2535	1	2026-09-01	2027-01-20
2536	2	2026-09-01	2027-01-20
2537	1	2026-09-01	2027-01-20
2538	2	2026-09-01	2027-01-20
2539	1	2026-09-01	2027-01-20
2540	2	2026-09-01	2027-01-20
2541	1	2026-09-01	2027-01-20
2542	2	2026-09-01	2027-01-20
2543	1	2026-09-01	2027-01-20
2544	2	2026-09-01	2027-01-20
2545	1	2026-09-01	2027-01-20
2546	2	2026-09-01	2027-01-20
2547	1	2026-09-01	2027-01-20
2548	2	2026-09-01	2027-01-20
2549	1	2026-09-01	2027-01-20
2550	2	2026-09-01	2027-01-20
2551	1	2026-09-01	2027-01-20
2552	2	2026-09-01	2027-01-20
2553	1	2026-09-01	2027-01-20
2554	2	2026-09-01	2027-01-20
2555	1	2026-09-01	2027-01-20
2556	2	2026-09-01	2027-01-20
2557	1	2026-09-01	2027-01-20
2558	2	2026-09-01	2027-01-20
2559	1	2026-09-01	2027-01-20
2560	2	2026-09-01	2027-01-20
2561	1	2026-09-01	2027-01-20
2562	2	2026-09-01	2027-01-20
2563	1	2026-09-01	2027-01-20
2564	2	2026-09-01	2027-01-20
2565	1	2026-09-01	2027-01-20
2566	2	2026-09-01	2027-01-20
2567	1	2026-09-01	2027-01-20
2568	2	2026-09-01	2027-01-20
2569	1	2026-09-01	2027-01-20
2570	2	2026-09-01	2027-01-20
2571	1	2026-09-01	2027-01-20
2572	2	2026-09-01	2027-01-20
2573	1	2026-09-01	2027-01-20
2574	2	2026-09-01	2027-01-20
2575	1	2026-09-01	2027-01-20
2576	2	2026-09-01	2027-01-20
2577	1	2026-09-01	2027-01-20
2578	2	2026-09-01	2027-01-20
2579	1	2026-09-01	2027-01-20
2580	2	2026-09-01	2027-01-20
2581	1	2026-09-01	2027-01-20
2582	2	2026-09-01	2027-01-20
2583	1	2026-09-01	2027-01-20
2584	2	2026-09-01	2027-01-20
2585	1	2026-09-01	2027-01-20
2586	2	2026-09-01	2027-01-20
2587	1	2026-09-01	2027-01-20
2588	2	2026-09-01	2027-01-20
2589	1	2026-09-01	2027-01-20
2590	2	2026-09-01	2027-01-20
2591	1	2026-09-01	2027-01-20
2592	2	2026-09-01	2027-01-20
2593	1	2026-09-01	2027-01-20
2594	2	2026-09-01	2027-01-20
2595	1	2026-09-01	2027-01-20
2596	2	2026-09-01	2027-01-20
2597	1	2026-09-01	2027-01-20
2598	2	2026-09-01	2027-01-20
2599	1	2026-09-01	2027-01-20
2600	2	2026-09-01	2027-01-20
2601	1	2026-09-01	2027-01-20
2602	2	2026-09-01	2027-01-20
2603	1	2026-09-01	2027-01-20
2604	2	2026-09-01	2027-01-20
2605	1	2026-09-01	2027-01-20
2606	2	2026-09-01	2027-01-20
2607	1	2026-09-01	2027-01-20
2608	2	2026-09-01	2027-01-20
2609	1	2026-09-01	2027-01-20
2610	2	2026-09-01	2027-01-20
2611	1	2026-09-01	2027-01-20
2612	2	2026-09-01	2027-01-20
2613	1	2026-09-01	2027-01-20
2614	2	2026-09-01	2027-01-20
2615	1	2026-09-01	2027-01-20
2616	2	2026-09-01	2027-01-20
2617	1	2026-09-01	2027-01-20
2618	2	2026-09-01	2027-01-20
2619	1	2026-09-01	2027-01-20
2620	2	2026-09-01	2027-01-20
2621	1	2026-09-01	2027-01-20
2622	2	2026-09-01	2027-01-20
2623	1	2026-09-01	2027-01-20
2624	2	2026-09-01	2027-01-20
2625	1	2026-09-01	2027-01-20
2626	2	2026-09-01	2027-01-20
2627	1	2026-09-01	2027-01-20
2628	2	2026-09-01	2027-01-20
2629	1	2026-09-01	2027-01-20
2630	2	2026-09-01	2027-01-20
2631	1	2026-09-01	2027-01-20
2632	2	2026-09-01	2027-01-20
2633	1	2026-09-01	2027-01-20
2634	2	2026-09-01	2027-01-20
2635	1	2026-09-01	2027-01-20
2636	2	2026-09-01	2027-01-20
2637	1	2026-09-01	2027-01-20
2638	2	2026-09-01	2027-01-20
2639	1	2026-09-01	2027-01-20
2640	2	2026-09-01	2027-01-20
2641	1	2026-09-01	2027-01-20
2642	2	2026-09-01	2027-01-20
2643	1	2026-09-01	2027-01-20
2644	2	2026-09-01	2027-01-20
2645	1	2026-09-01	2027-01-20
2646	2	2026-09-01	2027-01-20
2647	1	2026-09-01	2027-01-20
2648	2	2026-09-01	2027-01-20
2649	1	2026-09-01	2027-01-20
2650	2	2026-09-01	2027-01-20
2651	1	2026-09-01	2027-01-20
2652	2	2026-09-01	2027-01-20
2653	1	2026-09-01	2027-01-20
2654	2	2026-09-01	2027-01-20
2655	1	2026-09-01	2027-01-20
2656	2	2026-09-01	2027-01-20
2657	1	2026-09-01	2027-01-20
2658	2	2026-09-01	2027-01-20
2659	1	2026-09-01	2027-01-20
2660	2	2026-09-01	2027-01-20
2661	1	2026-09-01	2027-01-20
2662	2	2026-09-01	2027-01-20
2663	1	2026-09-01	2027-01-20
2664	2	2026-09-01	2027-01-20
2665	1	2026-09-01	2027-01-20
2666	2	2026-09-01	2027-01-20
2667	1	2026-09-01	2027-01-20
2668	2	2026-09-01	2027-01-20
2669	1	2026-09-01	2027-01-20
2670	2	2026-09-01	2027-01-20
2671	1	2026-09-01	2027-01-20
2672	2	2026-09-01	2027-01-20
2673	1	2026-09-01	2027-01-20
2674	2	2026-09-01	2027-01-20
2675	1	2026-09-01	2027-01-20
2676	2	2026-09-01	2027-01-20
2677	1	2026-09-01	2027-01-20
2678	2	2026-09-01	2027-01-20
2679	1	2026-09-01	2027-01-20
2680	2	2026-09-01	2027-01-20
2681	1	2026-09-01	2027-01-20
2682	2	2026-09-01	2027-01-20
2683	1	2026-09-01	2027-01-20
2684	2	2026-09-01	2027-01-20
2685	1	2026-09-01	2027-01-20
2686	2	2026-09-01	2027-01-20
2687	1	2026-09-01	2027-01-20
2688	2	2026-09-01	2027-01-20
2689	1	2026-09-01	2027-01-20
2690	2	2026-09-01	2027-01-20
2691	1	2026-09-01	2027-01-20
2692	2	2026-09-01	2027-01-20
2693	1	2026-09-01	2027-01-20
2694	2	2026-09-01	2027-01-20
2695	1	2026-09-01	2027-01-20
2696	2	2026-09-01	2027-01-20
2697	1	2026-09-01	2027-01-20
2698	2	2026-09-01	2027-01-20
2699	1	2026-09-01	2027-01-20
2700	2	2026-09-01	2027-01-20
2701	1	2026-09-01	2027-01-20
2702	2	2026-09-01	2027-01-20
2703	1	2026-09-01	2027-01-20
2704	2	2026-09-01	2027-01-20
2705	1	2026-09-01	2027-01-20
2706	2	2026-09-01	2027-01-20
2707	1	2026-09-01	2027-01-20
2708	2	2026-09-01	2027-01-20
2709	1	2026-09-01	2027-01-20
2710	2	2026-09-01	2027-01-20
2711	1	2026-09-01	2027-01-20
2712	2	2026-09-01	2027-01-20
2713	1	2026-09-01	2027-01-20
2714	2	2026-09-01	2027-01-20
2715	1	2026-09-01	2027-01-20
2716	2	2026-09-01	2027-01-20
2717	1	2026-09-01	2027-01-20
2718	2	2026-09-01	2027-01-20
2719	1	2026-09-01	2027-01-20
2720	2	2026-09-01	2027-01-20
2721	1	2026-09-01	2027-01-20
2722	2	2026-09-01	2027-01-20
2723	1	2026-09-01	2027-01-20
2724	2	2026-09-01	2027-01-20
2725	1	2026-09-01	2027-01-20
2726	2	2026-09-01	2027-01-20
2727	1	2026-09-01	2027-01-20
2728	2	2026-09-01	2027-01-20
2729	1	2026-09-01	2027-01-20
2730	2	2026-09-01	2027-01-20
2731	1	2026-09-01	2027-01-20
2732	2	2026-09-01	2027-01-20
2733	1	2026-09-01	2027-01-20
2734	2	2026-09-01	2027-01-20
2735	1	2026-09-01	2027-01-20
2736	2	2026-09-01	2027-01-20
2737	1	2026-09-01	2027-01-20
2738	2	2026-09-01	2027-01-20
2739	1	2026-09-01	2027-01-20
2740	2	2026-09-01	2027-01-20
2741	1	2026-09-01	2027-01-20
2742	2	2026-09-01	2027-01-20
2743	1	2026-09-01	2027-01-20
2744	2	2026-09-01	2027-01-20
2745	1	2026-09-01	2027-01-20
2746	2	2026-09-01	2027-01-20
2747	1	2026-09-01	2027-01-20
2748	2	2026-09-01	2027-01-20
2749	1	2026-09-01	2027-01-20
2750	2	2026-09-01	2027-01-20
2751	1	2026-09-01	2027-01-20
2752	2	2026-09-01	2027-01-20
2753	1	2026-09-01	2027-01-20
2754	2	2026-09-01	2027-01-20
2755	1	2026-09-01	2027-01-20
2756	2	2026-09-01	2027-01-20
2757	1	2026-09-01	2027-01-20
2758	2	2026-09-01	2027-01-20
2759	1	2026-09-01	2027-01-20
2760	2	2026-09-01	2027-01-20
2761	1	2026-09-01	2027-01-20
2762	2	2026-09-01	2027-01-20
2763	1	2026-09-01	2027-01-20
2764	2	2026-09-01	2027-01-20
2765	1	2026-09-01	2027-01-20
2766	2	2026-09-01	2027-01-20
2767	1	2026-09-01	2027-01-20
2768	2	2026-09-01	2027-01-20
2769	1	2026-09-01	2027-01-20
2770	2	2026-09-01	2027-01-20
2771	1	2026-09-01	2027-01-20
2772	2	2026-09-01	2027-01-20
2773	1	2026-09-01	2027-01-20
2774	2	2026-09-01	2027-01-20
2775	1	2026-09-01	2027-01-20
2776	2	2026-09-01	2027-01-20
2777	1	2026-09-01	2027-01-20
2778	2	2026-09-01	2027-01-20
2779	1	2026-09-01	2027-01-20
2780	2	2026-09-01	2027-01-20
2781	1	2026-09-01	2027-01-20
2782	2	2026-09-01	2027-01-20
2783	1	2026-09-01	2027-01-20
2784	2	2026-09-01	2027-01-20
2785	1	2026-09-01	2027-01-20
2786	2	2026-09-01	2027-01-20
2787	1	2026-09-01	2027-01-20
2788	2	2026-09-01	2027-01-20
2789	1	2026-09-01	2027-01-20
2790	2	2026-09-01	2027-01-20
2791	1	2026-09-01	2027-01-20
2792	2	2026-09-01	2027-01-20
2793	1	2026-09-01	2027-01-20
2794	2	2026-09-01	2027-01-20
2795	1	2026-09-01	2027-01-20
2796	2	2026-09-01	2027-01-20
2797	1	2026-09-01	2027-01-20
2798	2	2026-09-01	2027-01-20
2799	1	2026-09-01	2027-01-20
2800	2	2026-09-01	2027-01-20
2801	1	2026-09-01	2027-01-20
2802	2	2026-09-01	2027-01-20
2803	1	2026-09-01	2027-01-20
2804	2	2026-09-01	2027-01-20
2805	1	2026-09-01	2027-01-20
2806	2	2026-09-01	2027-01-20
2807	1	2026-09-01	2027-01-20
2808	2	2026-09-01	2027-01-20
2809	1	2026-09-01	2027-01-20
2810	2	2026-09-01	2027-01-20
2811	1	2026-09-01	2027-01-20
2812	2	2026-09-01	2027-01-20
2813	1	2026-09-01	2027-01-20
2814	2	2026-09-01	2027-01-20
2815	1	2026-09-01	2027-01-20
2816	2	2026-09-01	2027-01-20
2817	1	2026-09-01	2027-01-20
2818	2	2026-09-01	2027-01-20
2819	1	2026-09-01	2027-01-20
2820	2	2026-09-01	2027-01-20
2821	1	2026-09-01	2027-01-20
2822	2	2026-09-01	2027-01-20
2823	1	2026-09-01	2027-01-20
2824	2	2026-09-01	2027-01-20
2825	1	2026-09-01	2027-01-20
2826	2	2026-09-01	2027-01-20
2827	1	2026-09-01	2027-01-20
2828	2	2026-09-01	2027-01-20
2829	1	2026-09-01	2027-01-20
2830	2	2026-09-01	2027-01-20
2831	1	2026-09-01	2027-01-20
2832	2	2026-09-01	2027-01-20
2833	1	2026-09-01	2027-01-20
2834	2	2026-09-01	2027-01-20
2835	1	2026-09-01	2027-01-20
2836	2	2026-09-01	2027-01-20
2837	1	2026-09-01	2027-01-20
2838	2	2026-09-01	2027-01-20
2839	1	2026-09-01	2027-01-20
2840	2	2026-09-01	2027-01-20
2841	1	2026-09-01	2027-01-20
2842	2	2026-09-01	2027-01-20
2843	1	2026-09-01	2027-01-20
2844	2	2026-09-01	2027-01-20
2845	1	2026-09-01	2027-01-20
2846	2	2026-09-01	2027-01-20
2847	1	2026-09-01	2027-01-20
2848	2	2026-09-01	2027-01-20
2849	1	2026-09-01	2027-01-20
2850	2	2026-09-01	2027-01-20
2851	1	2026-09-01	2027-01-20
2852	2	2026-09-01	2027-01-20
2853	1	2026-09-01	2027-01-20
2854	2	2026-09-01	2027-01-20
2855	1	2026-09-01	2027-01-20
2856	2	2026-09-01	2027-01-20
2857	1	2026-09-01	2027-01-20
2858	2	2026-09-01	2027-01-20
2859	1	2026-09-01	2027-01-20
2860	2	2026-09-01	2027-01-20
2861	1	2026-09-01	2027-01-20
2862	2	2026-09-01	2027-01-20
2863	1	2026-09-01	2027-01-20
2864	2	2026-09-01	2027-01-20
2865	1	2026-09-01	2027-01-20
2866	2	2026-09-01	2027-01-20
2867	1	2026-09-01	2027-01-20
2868	2	2026-09-01	2027-01-20
2869	1	2026-09-01	2027-01-20
2870	2	2026-09-01	2027-01-20
2871	1	2026-09-01	2027-01-20
2872	2	2026-09-01	2027-01-20
2873	1	2026-09-01	2027-01-20
2874	2	2026-09-01	2027-01-20
2875	1	2026-09-01	2027-01-20
2876	2	2026-09-01	2027-01-20
2877	1	2026-09-01	2027-01-20
2878	2	2026-09-01	2027-01-20
2879	1	2026-09-01	2027-01-20
2880	2	2026-09-01	2027-01-20
2881	1	2026-09-01	2027-01-20
2882	2	2026-09-01	2027-01-20
2883	1	2026-09-01	2027-01-20
2884	2	2026-09-01	2027-01-20
2885	1	2026-09-01	2027-01-20
2886	2	2026-09-01	2027-01-20
2887	1	2026-09-01	2027-01-20
2888	2	2026-09-01	2027-01-20
2889	1	2026-09-01	2027-01-20
2890	2	2026-09-01	2027-01-20
2891	1	2026-09-01	2027-01-20
2892	2	2026-09-01	2027-01-20
2893	1	2026-09-01	2027-01-20
2894	2	2026-09-01	2027-01-20
2895	1	2026-09-01	2027-01-20
2896	2	2026-09-01	2027-01-20
2897	1	2026-09-01	2027-01-20
2898	2	2026-09-01	2027-01-20
2899	1	2026-09-01	2027-01-20
2900	2	2026-09-01	2027-01-20
2901	1	2026-09-01	2027-01-20
2902	2	2026-09-01	2027-01-20
2903	1	2026-09-01	2027-01-20
2904	2	2026-09-01	2027-01-20
2905	1	2026-09-01	2027-01-20
2906	2	2026-09-01	2027-01-20
2907	1	2026-09-01	2027-01-20
2908	2	2026-09-01	2027-01-20
2909	1	2026-09-01	2027-01-20
2910	2	2026-09-01	2027-01-20
2911	1	2026-09-01	2027-01-20
2912	2	2026-09-01	2027-01-20
2913	1	2026-09-01	2027-01-20
2914	2	2026-09-01	2027-01-20
2915	1	2026-09-01	2027-01-20
2916	2	2026-09-01	2027-01-20
2917	1	2026-09-01	2027-01-20
2918	2	2026-09-01	2027-01-20
2919	1	2026-09-01	2027-01-20
2920	2	2026-09-01	2027-01-20
2921	1	2026-09-01	2027-01-20
2922	2	2026-09-01	2027-01-20
2923	1	2026-09-01	2027-01-20
2924	2	2026-09-01	2027-01-20
2925	1	2026-09-01	2027-01-20
2926	2	2026-09-01	2027-01-20
2927	1	2026-09-01	2027-01-20
2928	2	2026-09-01	2027-01-20
2929	1	2026-09-01	2027-01-20
2930	2	2026-09-01	2027-01-20
2931	1	2026-09-01	2027-01-20
2932	2	2026-09-01	2027-01-20
2933	1	2026-09-01	2027-01-20
2934	2	2026-09-01	2027-01-20
2935	1	2026-09-01	2027-01-20
2936	2	2026-09-01	2027-01-20
2937	1	2026-09-01	2027-01-20
2938	2	2026-09-01	2027-01-20
2939	1	2026-09-01	2027-01-20
2940	2	2026-09-01	2027-01-20
2941	1	2026-09-01	2027-01-20
2942	2	2026-09-01	2027-01-20
2943	1	2026-09-01	2027-01-20
2944	2	2026-09-01	2027-01-20
2945	1	2026-09-01	2027-01-20
2946	2	2026-09-01	2027-01-20
2947	1	2026-09-01	2027-01-20
2948	2	2026-09-01	2027-01-20
2949	1	2026-09-01	2027-01-20
2950	2	2026-09-01	2027-01-20
2951	1	2026-09-01	2027-01-20
2952	2	2026-09-01	2027-01-20
2953	1	2026-09-01	2027-01-20
2954	2	2026-09-01	2027-01-20
2955	1	2026-09-01	2027-01-20
2956	2	2026-09-01	2027-01-20
2957	1	2026-09-01	2027-01-20
2958	2	2026-09-01	2027-01-20
2959	1	2026-09-01	2027-01-20
2960	2	2026-09-01	2027-01-20
2961	1	2026-09-01	2027-01-20
2962	2	2026-09-01	2027-01-20
2963	1	2026-09-01	2027-01-20
2964	2	2026-09-01	2027-01-20
2965	1	2026-09-01	2027-01-20
2966	2	2026-09-01	2027-01-20
2967	1	2026-09-01	2027-01-20
2968	2	2026-09-01	2027-01-20
2969	1	2026-09-01	2027-01-20
2970	2	2026-09-01	2027-01-20
2971	1	2026-09-01	2027-01-20
2972	2	2026-09-01	2027-01-20
2973	1	2026-09-01	2027-01-20
2974	2	2026-09-01	2027-01-20
2975	1	2026-09-01	2027-01-20
2976	2	2026-09-01	2027-01-20
2977	1	2026-09-01	2027-01-20
2978	2	2026-09-01	2027-01-20
2979	1	2026-09-01	2027-01-20
2980	2	2026-09-01	2027-01-20
2981	1	2026-09-01	2027-01-20
2982	2	2026-09-01	2027-01-20
2983	1	2026-09-01	2027-01-20
2984	2	2026-09-01	2027-01-20
2985	1	2026-09-01	2027-01-20
2986	2	2026-09-01	2027-01-20
2987	1	2026-09-01	2027-01-20
2988	2	2026-09-01	2027-01-20
2989	1	2026-09-01	2027-01-20
2990	2	2026-09-01	2027-01-20
2991	1	2026-09-01	2027-01-20
2992	2	2026-09-01	2027-01-20
2993	1	2026-09-01	2027-01-20
2994	2	2026-09-01	2027-01-20
2995	1	2026-09-01	2027-01-20
2996	2	2026-09-01	2027-01-20
2997	1	2026-09-01	2027-01-20
2998	2	2026-09-01	2027-01-20
2999	1	2026-09-01	2027-01-20
3000	2	2026-09-01	2027-01-20
3001	1	2026-09-01	2027-01-20
3002	2	2026-09-01	2027-01-20
3003	1	2026-09-01	2027-01-20
3004	2	2026-09-01	2027-01-20
3005	1	2026-09-01	2027-01-20
3006	2	2026-09-01	2027-01-20
3007	1	2026-09-01	2027-01-20
3008	2	2026-09-01	2027-01-20
3009	1	2026-09-01	2027-01-20
3010	2	2026-09-01	2027-01-20
3011	1	2026-09-01	2027-01-20
3012	2	2026-09-01	2027-01-20
3013	1	2026-09-01	2027-01-20
3014	2	2026-09-01	2027-01-20
3015	1	2026-09-01	2027-01-20
3016	2	2026-09-01	2027-01-20
3017	1	2026-09-01	2027-01-20
3018	2	2026-09-01	2027-01-20
3019	1	2026-09-01	2027-01-20
3020	2	2026-09-01	2027-01-20
3021	1	2026-09-01	2027-01-20
3022	2	2026-09-01	2027-01-20
3023	1	2026-09-01	2027-01-20
3024	2	2026-09-01	2027-01-20
3025	1	2026-09-01	2027-01-20
3026	2	2026-09-01	2027-01-20
3027	1	2026-09-01	2027-01-20
3028	2	2026-09-01	2027-01-20
3029	1	2026-09-01	2027-01-20
3030	2	2026-09-01	2027-01-20
3031	1	2026-09-01	2027-01-20
3032	2	2026-09-01	2027-01-20
3033	1	2026-09-01	2027-01-20
3034	2	2026-09-01	2027-01-20
3035	1	2026-09-01	2027-01-20
3036	2	2026-09-01	2027-01-20
3037	1	2026-09-01	2027-01-20
3038	2	2026-09-01	2027-01-20
3039	1	2026-09-01	2027-01-20
3040	2	2026-09-01	2027-01-20
3041	1	2026-09-01	2027-01-20
3042	2	2026-09-01	2027-01-20
3043	1	2026-09-01	2027-01-20
3044	2	2026-09-01	2027-01-20
3045	1	2026-09-01	2027-01-20
3046	2	2026-09-01	2027-01-20
3047	1	2026-09-01	2027-01-20
3048	2	2026-09-01	2027-01-20
3049	1	2026-09-01	2027-01-20
3050	2	2026-09-01	2027-01-20
3051	1	2026-09-01	2027-01-20
3052	2	2026-09-01	2027-01-20
3053	1	2026-09-01	2027-01-20
3054	2	2026-09-01	2027-01-20
3055	1	2026-09-01	2027-01-20
3056	2	2026-09-01	2027-01-20
3057	1	2026-09-01	2027-01-20
3058	2	2026-09-01	2027-01-20
3059	1	2026-09-01	2027-01-20
3060	2	2026-09-01	2027-01-20
3061	1	2026-09-01	2027-01-20
3062	2	2026-09-01	2027-01-20
3063	1	2026-09-01	2027-01-20
3064	2	2026-09-01	2027-01-20
3065	1	2026-09-01	2027-01-20
3066	2	2026-09-01	2027-01-20
3067	1	2026-09-01	2027-01-20
3068	2	2026-09-01	2027-01-20
3069	1	2026-09-01	2027-01-20
3070	2	2026-09-01	2027-01-20
3071	1	2026-09-01	2027-01-20
3072	2	2026-09-01	2027-01-20
3073	1	2026-09-01	2027-01-20
3074	2	2026-09-01	2027-01-20
3075	1	2026-09-01	2027-01-20
3076	2	2026-09-01	2027-01-20
3077	1	2026-09-01	2027-01-20
3078	2	2026-09-01	2027-01-20
3079	1	2026-09-01	2027-01-20
3080	2	2026-09-01	2027-01-20
3081	1	2026-09-01	2027-01-20
3082	2	2026-09-01	2027-01-20
3083	1	2026-09-01	2027-01-20
3084	2	2026-09-01	2027-01-20
3085	1	2026-09-01	2027-01-20
3086	2	2026-09-01	2027-01-20
3087	1	2026-09-01	2027-01-20
3088	2	2026-09-01	2027-01-20
3089	1	2026-09-01	2027-01-20
3090	2	2026-09-01	2027-01-20
3091	1	2026-09-01	2027-01-20
3092	2	2026-09-01	2027-01-20
3093	1	2026-09-01	2027-01-20
3094	2	2026-09-01	2027-01-20
3095	1	2026-09-01	2027-01-20
3096	2	2026-09-01	2027-01-20
3097	1	2026-09-01	2027-01-20
3098	2	2026-09-01	2027-01-20
3099	1	2026-09-01	2027-01-20
3100	2	2026-09-01	2027-01-20
3101	1	2026-09-01	2027-01-20
3102	2	2026-09-01	2027-01-20
3103	1	2026-09-01	2027-01-20
3104	2	2026-09-01	2027-01-20
3105	1	2026-09-01	2027-01-20
3106	2	2026-09-01	2027-01-20
3107	1	2026-09-01	2027-01-20
3108	2	2026-09-01	2027-01-20
3109	1	2026-09-01	2027-01-20
3110	2	2026-09-01	2027-01-20
3111	1	2026-09-01	2027-01-20
3112	2	2026-09-01	2027-01-20
3113	1	2026-09-01	2027-01-20
3114	2	2026-09-01	2027-01-20
3115	1	2026-09-01	2027-01-20
3116	2	2026-09-01	2027-01-20
3117	1	2026-09-01	2027-01-20
3118	2	2026-09-01	2027-01-20
3119	1	2026-09-01	2027-01-20
3120	2	2026-09-01	2027-01-20
3121	1	2026-09-01	2027-01-20
3122	2	2026-09-01	2027-01-20
3123	1	2026-09-01	2027-01-20
3124	2	2026-09-01	2027-01-20
3125	1	2026-09-01	2027-01-20
3126	2	2026-09-01	2027-01-20
3127	1	2026-09-01	2027-01-20
3128	2	2026-09-01	2027-01-20
3129	1	2026-09-01	2027-01-20
3130	2	2026-09-01	2027-01-20
3131	1	2026-09-01	2027-01-20
3132	2	2026-09-01	2027-01-20
3133	1	2026-09-01	2027-01-20
3134	2	2026-09-01	2027-01-20
3135	1	2026-09-01	2027-01-20
3136	2	2026-09-01	2027-01-20
3137	1	2026-09-01	2027-01-20
3138	2	2026-09-01	2027-01-20
3139	1	2026-09-01	2027-01-20
3140	2	2026-09-01	2027-01-20
3141	1	2026-09-01	2027-01-20
3142	2	2026-09-01	2027-01-20
3143	1	2026-09-01	2027-01-20
3144	2	2026-09-01	2027-01-20
3145	1	2026-09-01	2027-01-20
3146	2	2026-09-01	2027-01-20
3147	1	2026-09-01	2027-01-20
3148	2	2026-09-01	2027-01-20
3149	1	2026-09-01	2027-01-20
3150	2	2026-09-01	2027-01-20
3151	1	2026-09-01	2027-01-20
3152	2	2026-09-01	2027-01-20
3153	1	2026-09-01	2027-01-20
3154	2	2026-09-01	2027-01-20
3155	1	2026-09-01	2027-01-20
3156	2	2026-09-01	2027-01-20
3157	1	2026-09-01	2027-01-20
3158	2	2026-09-01	2027-01-20
3159	1	2026-09-01	2027-01-20
3160	2	2026-09-01	2027-01-20
3161	1	2026-09-01	2027-01-20
3162	2	2026-09-01	2027-01-20
3163	1	2026-09-01	2027-01-20
3164	2	2026-09-01	2027-01-20
3165	1	2026-09-01	2027-01-20
3166	2	2026-09-01	2027-01-20
3167	1	2026-09-01	2027-01-20
3168	2	2026-09-01	2027-01-20
3169	1	2026-09-01	2027-01-20
3170	2	2026-09-01	2027-01-20
3171	1	2026-09-01	2027-01-20
3172	2	2026-09-01	2027-01-20
3173	1	2026-09-01	2027-01-20
3174	2	2026-09-01	2027-01-20
3175	1	2026-09-01	2027-01-20
3176	2	2026-09-01	2027-01-20
3177	1	2026-09-01	2027-01-20
3178	2	2026-09-01	2027-01-20
3179	1	2026-09-01	2027-01-20
3180	2	2026-09-01	2027-01-20
3181	1	2026-09-01	2027-01-20
3182	2	2026-09-01	2027-01-20
3183	1	2026-09-01	2027-01-20
3184	2	2026-09-01	2027-01-20
3185	1	2026-09-01	2027-01-20
3186	2	2026-09-01	2027-01-20
3187	1	2026-09-01	2027-01-20
3188	2	2026-09-01	2027-01-20
3189	1	2026-09-01	2027-01-20
3190	2	2026-09-01	2027-01-20
3191	1	2026-09-01	2027-01-20
3192	2	2026-09-01	2027-01-20
3193	1	2026-09-01	2027-01-20
3194	2	2026-09-01	2027-01-20
3195	1	2026-09-01	2027-01-20
3196	2	2026-09-01	2027-01-20
3197	1	2026-09-01	2027-01-20
3198	2	2026-09-01	2027-01-20
3199	1	2026-09-01	2027-01-20
3200	2	2026-09-01	2027-01-20
3201	1	2026-09-01	2027-01-20
3202	2	2026-09-01	2027-01-20
3203	1	2026-09-01	2027-01-20
3204	2	2026-09-01	2027-01-20
3205	1	2026-09-01	2027-01-20
3206	2	2026-09-01	2027-01-20
3207	1	2026-09-01	2027-01-20
3208	2	2026-09-01	2027-01-20
3209	1	2026-09-01	2027-01-20
3210	2	2026-09-01	2027-01-20
3211	1	2026-09-01	2027-01-20
3212	2	2026-09-01	2027-01-20
3213	1	2026-09-01	2027-01-20
3214	2	2026-09-01	2027-01-20
3215	1	2026-09-01	2027-01-20
3216	2	2026-09-01	2027-01-20
3217	1	2026-09-01	2027-01-20
3218	2	2026-09-01	2027-01-20
3219	1	2026-09-01	2027-01-20
3220	2	2026-09-01	2027-01-20
3221	1	2026-09-01	2027-01-20
3222	2	2026-09-01	2027-01-20
3223	1	2026-09-01	2027-01-20
3224	2	2026-09-01	2027-01-20
3225	1	2026-09-01	2027-01-20
3226	2	2026-09-01	2027-01-20
3227	1	2026-09-01	2027-01-20
3228	2	2026-09-01	2027-01-20
3229	1	2026-09-01	2027-01-20
3230	2	2026-09-01	2027-01-20
3231	1	2026-09-01	2027-01-20
3232	2	2026-09-01	2027-01-20
3233	1	2026-09-01	2027-01-20
3234	2	2026-09-01	2027-01-20
3235	1	2026-09-01	2027-01-20
3236	2	2026-09-01	2027-01-20
3237	1	2026-09-01	2027-01-20
3238	2	2026-09-01	2027-01-20
3239	1	2026-09-01	2027-01-20
3240	2	2026-09-01	2027-01-20
3241	1	2026-09-01	2027-01-20
3242	2	2026-09-01	2027-01-20
3243	1	2026-09-01	2027-01-20
3244	2	2026-09-01	2027-01-20
3245	1	2026-09-01	2027-01-20
3246	2	2026-09-01	2027-01-20
3247	1	2026-09-01	2027-01-20
3248	2	2026-09-01	2027-01-20
3249	1	2026-09-01	2027-01-20
3250	2	2026-09-01	2027-01-20
3251	1	2026-09-01	2027-01-20
3252	2	2026-09-01	2027-01-20
3253	1	2026-09-01	2027-01-20
3254	2	2026-09-01	2027-01-20
3255	1	2026-09-01	2027-01-20
3256	2	2026-09-01	2027-01-20
3257	1	2026-09-01	2027-01-20
3258	2	2026-09-01	2027-01-20
3259	1	2026-09-01	2027-01-20
3260	2	2026-09-01	2027-01-20
3261	1	2026-09-01	2027-01-20
3262	2	2026-09-01	2027-01-20
3263	1	2026-09-01	2027-01-20
3264	2	2026-09-01	2027-01-20
3265	1	2026-09-01	2027-01-20
3266	2	2026-09-01	2027-01-20
3267	1	2026-09-01	2027-01-20
3268	2	2026-09-01	2027-01-20
3269	1	2026-09-01	2027-01-20
3270	2	2026-09-01	2027-01-20
3271	1	2026-09-01	2027-01-20
3272	2	2026-09-01	2027-01-20
3273	1	2026-09-01	2027-01-20
3274	2	2026-09-01	2027-01-20
3275	1	2026-09-01	2027-01-20
3276	2	2026-09-01	2027-01-20
3277	1	2026-09-01	2027-01-20
3278	2	2026-09-01	2027-01-20
3279	1	2026-09-01	2027-01-20
3280	2	2026-09-01	2027-01-20
3281	1	2026-09-01	2027-01-20
3282	2	2026-09-01	2027-01-20
3283	1	2026-09-01	2027-01-20
3284	2	2026-09-01	2027-01-20
3285	1	2026-09-01	2027-01-20
3286	2	2026-09-01	2027-01-20
3287	1	2026-09-01	2027-01-20
3288	2	2026-09-01	2027-01-20
3289	1	2026-09-01	2027-01-20
3290	2	2026-09-01	2027-01-20
3291	1	2026-09-01	2027-01-20
3292	2	2026-09-01	2027-01-20
3293	1	2026-09-01	2027-01-20
3294	2	2026-09-01	2027-01-20
3295	1	2026-09-01	2027-01-20
3296	2	2026-09-01	2027-01-20
3297	1	2026-09-01	2027-01-20
3298	2	2026-09-01	2027-01-20
3299	1	2026-09-01	2027-01-20
3300	2	2026-09-01	2027-01-20
3301	1	2026-09-01	2027-01-20
3302	2	2026-09-01	2027-01-20
3303	1	2026-09-01	2027-01-20
3304	2	2026-09-01	2027-01-20
3305	1	2026-09-01	2027-01-20
3306	2	2026-09-01	2027-01-20
3307	1	2026-09-01	2027-01-20
3308	2	2026-09-01	2027-01-20
3309	1	2026-09-01	2027-01-20
3310	2	2026-09-01	2027-01-20
3311	1	2026-09-01	2027-01-20
3312	2	2026-09-01	2027-01-20
3313	1	2026-09-01	2027-01-20
3314	2	2026-09-01	2027-01-20
3315	1	2026-09-01	2027-01-20
3316	2	2026-09-01	2027-01-20
3317	1	2026-09-01	2027-01-20
3318	2	2026-09-01	2027-01-20
3319	1	2026-09-01	2027-01-20
3320	2	2026-09-01	2027-01-20
3321	1	2026-09-01	2027-01-20
3322	2	2026-09-01	2027-01-20
3323	1	2026-09-01	2027-01-20
3324	2	2026-09-01	2027-01-20
3325	1	2026-09-01	2027-01-20
3326	2	2026-09-01	2027-01-20
3327	1	2026-09-01	2027-01-20
3328	2	2026-09-01	2027-01-20
3329	1	2026-09-01	2027-01-20
3330	2	2026-09-01	2027-01-20
3331	1	2026-09-01	2027-01-20
3332	2	2026-09-01	2027-01-20
3333	1	2026-09-01	2027-01-20
3334	2	2026-09-01	2027-01-20
3335	1	2026-09-01	2027-01-20
3336	2	2026-09-01	2027-01-20
3337	1	2026-09-01	2027-01-20
3338	2	2026-09-01	2027-01-20
3339	1	2026-09-01	2027-01-20
3340	2	2026-09-01	2027-01-20
3341	1	2026-09-01	2027-01-20
3342	2	2026-09-01	2027-01-20
3343	1	2026-09-01	2027-01-20
3344	2	2026-09-01	2027-01-20
3345	1	2026-09-01	2027-01-20
3346	2	2026-09-01	2027-01-20
3347	1	2026-09-01	2027-01-20
3348	2	2026-09-01	2027-01-20
3349	1	2026-09-01	2027-01-20
3350	2	2026-09-01	2027-01-20
3351	1	2026-09-01	2027-01-20
3352	2	2026-09-01	2027-01-20
3353	1	2026-09-01	2027-01-20
3354	2	2026-09-01	2027-01-20
3355	1	2026-09-01	2027-01-20
3356	2	2026-09-01	2027-01-20
3357	1	2026-09-01	2027-01-20
3358	2	2026-09-01	2027-01-20
3359	1	2026-09-01	2027-01-20
3360	2	2026-09-01	2027-01-20
3361	1	2026-09-01	2027-01-20
3362	2	2026-09-01	2027-01-20
3363	1	2026-09-01	2027-01-20
3364	2	2026-09-01	2027-01-20
3365	1	2026-09-01	2027-01-20
3366	2	2026-09-01	2027-01-20
3367	1	2026-09-01	2027-01-20
3368	2	2026-09-01	2027-01-20
3369	1	2026-09-01	2027-01-20
3370	2	2026-09-01	2027-01-20
3371	1	2026-09-01	2027-01-20
3372	2	2026-09-01	2027-01-20
3373	1	2026-09-01	2027-01-20
3374	2	2026-09-01	2027-01-20
3375	1	2026-09-01	2027-01-20
3376	2	2026-09-01	2027-01-20
3377	1	2026-09-01	2027-01-20
3378	2	2026-09-01	2027-01-20
3379	1	2026-09-01	2027-01-20
3380	2	2026-09-01	2027-01-20
3381	1	2026-09-01	2027-01-20
3382	2	2026-09-01	2027-01-20
3383	1	2026-09-01	2027-01-20
3384	2	2026-09-01	2027-01-20
3385	1	2026-09-01	2027-01-20
3386	2	2026-09-01	2027-01-20
3387	1	2026-09-01	2027-01-20
3388	2	2026-09-01	2027-01-20
3389	1	2026-09-01	2027-01-20
3390	2	2026-09-01	2027-01-20
3391	1	2026-09-01	2027-01-20
3392	2	2026-09-01	2027-01-20
3393	1	2026-09-01	2027-01-20
3394	2	2026-09-01	2027-01-20
3395	1	2026-09-01	2027-01-20
3396	2	2026-09-01	2027-01-20
3397	1	2026-09-01	2027-01-20
3398	2	2026-09-01	2027-01-20
3399	1	2026-09-01	2027-01-20
3400	2	2026-09-01	2027-01-20
3401	1	2026-09-01	2027-01-20
3402	2	2026-09-01	2027-01-20
3403	1	2026-09-01	2027-01-20
3404	2	2026-09-01	2027-01-20
3405	1	2026-09-01	2027-01-20
3406	2	2026-09-01	2027-01-20
3407	1	2026-09-01	2027-01-20
3408	2	2026-09-01	2027-01-20
3409	1	2026-09-01	2027-01-20
3410	2	2026-09-01	2027-01-20
3411	1	2026-09-01	2027-01-20
3412	2	2026-09-01	2027-01-20
3413	1	2026-09-01	2027-01-20
3414	2	2026-09-01	2027-01-20
3415	1	2026-09-01	2027-01-20
3416	2	2026-09-01	2027-01-20
3417	1	2026-09-01	2027-01-20
3418	2	2026-09-01	2027-01-20
3419	1	2026-09-01	2027-01-20
3420	2	2026-09-01	2027-01-20
3421	1	2026-09-01	2027-01-20
3422	2	2026-09-01	2027-01-20
3423	1	2026-09-01	2027-01-20
3424	2	2026-09-01	2027-01-20
3425	1	2026-09-01	2027-01-20
3426	2	2026-09-01	2027-01-20
3427	1	2026-09-01	2027-01-20
3428	2	2026-09-01	2027-01-20
3429	1	2026-09-01	2027-01-20
3430	2	2026-09-01	2027-01-20
3431	1	2026-09-01	2027-01-20
3432	2	2026-09-01	2027-01-20
3433	1	2026-09-01	2027-01-20
3434	2	2026-09-01	2027-01-20
3435	1	2026-09-01	2027-01-20
3436	2	2026-09-01	2027-01-20
3437	1	2026-09-01	2027-01-20
3438	2	2026-09-01	2027-01-20
3439	1	2026-09-01	2027-01-20
3440	2	2026-09-01	2027-01-20
3441	1	2026-09-01	2027-01-20
3442	2	2026-09-01	2027-01-20
3443	1	2026-09-01	2027-01-20
3444	2	2026-09-01	2027-01-20
3445	1	2026-09-01	2027-01-20
3446	2	2026-09-01	2027-01-20
3447	1	2026-09-01	2027-01-20
3448	2	2026-09-01	2027-01-20
3449	1	2026-09-01	2027-01-20
3450	2	2026-09-01	2027-01-20
3451	1	2026-09-01	2027-01-20
3452	2	2026-09-01	2027-01-20
3453	1	2026-09-01	2027-01-20
3454	2	2026-09-01	2027-01-20
3455	1	2026-09-01	2027-01-20
3456	2	2026-09-01	2027-01-20
3457	1	2026-09-01	2027-01-20
3458	2	2026-09-01	2027-01-20
3459	1	2026-09-01	2027-01-20
3460	2	2026-09-01	2027-01-20
3461	1	2026-09-01	2027-01-20
3462	2	2026-09-01	2027-01-20
3463	1	2026-09-01	2027-01-20
3464	2	2026-09-01	2027-01-20
3465	1	2026-09-01	2027-01-20
3466	2	2026-09-01	2027-01-20
3467	1	2026-09-01	2027-01-20
3468	2	2026-09-01	2027-01-20
3469	1	2026-09-01	2027-01-20
3470	2	2026-09-01	2027-01-20
3471	1	2026-09-01	2027-01-20
3472	2	2026-09-01	2027-01-20
3473	1	2026-09-01	2027-01-20
3474	2	2026-09-01	2027-01-20
3475	1	2026-09-01	2027-01-20
3476	2	2026-09-01	2027-01-20
3477	1	2026-09-01	2027-01-20
3478	2	2026-09-01	2027-01-20
3479	1	2026-09-01	2027-01-20
3480	2	2026-09-01	2027-01-20
3481	1	2026-09-01	2027-01-20
3482	2	2026-09-01	2027-01-20
3483	1	2026-09-01	2027-01-20
3484	2	2026-09-01	2027-01-20
3485	1	2026-09-01	2027-01-20
3486	2	2026-09-01	2027-01-20
3487	1	2026-09-01	2027-01-20
3488	2	2026-09-01	2027-01-20
3489	1	2026-09-01	2027-01-20
3490	2	2026-09-01	2027-01-20
3491	1	2026-09-01	2027-01-20
3492	2	2026-09-01	2027-01-20
3493	1	2026-09-01	2027-01-20
3494	2	2026-09-01	2027-01-20
3495	1	2026-09-01	2027-01-20
3496	2	2026-09-01	2027-01-20
3497	1	2026-09-01	2027-01-20
3498	2	2026-09-01	2027-01-20
3499	1	2026-09-01	2027-01-20
3500	2	2026-09-01	2027-01-20
3501	1	2026-09-01	2027-01-20
3502	2	2026-09-01	2027-01-20
3503	1	2026-09-01	2027-01-20
3504	2	2026-09-01	2027-01-20
3505	1	2026-09-01	2027-01-20
3506	2	2026-09-01	2027-01-20
3507	1	2026-09-01	2027-01-20
3508	2	2026-09-01	2027-01-20
3509	1	2026-09-01	2027-01-20
3510	2	2026-09-01	2027-01-20
3511	1	2026-09-01	2027-01-20
3512	2	2026-09-01	2027-01-20
3513	1	2026-09-01	2027-01-20
3514	2	2026-09-01	2027-01-20
3515	1	2026-09-01	2027-01-20
3516	2	2026-09-01	2027-01-20
3517	1	2026-09-01	2027-01-20
3518	2	2026-09-01	2027-01-20
3519	1	2026-09-01	2027-01-20
3520	2	2026-09-01	2027-01-20
3521	1	2026-09-01	2027-01-20
3522	2	2026-09-01	2027-01-20
3523	1	2026-09-01	2027-01-20
3524	2	2026-09-01	2027-01-20
3525	1	2026-09-01	2027-01-20
3526	2	2026-09-01	2027-01-20
3527	1	2026-09-01	2027-01-20
3528	2	2026-09-01	2027-01-20
3529	1	2026-09-01	2027-01-20
3530	2	2026-09-01	2027-01-20
3531	1	2026-09-01	2027-01-20
3532	2	2026-09-01	2027-01-20
3533	1	2026-09-01	2027-01-20
3534	2	2026-09-01	2027-01-20
3535	1	2026-09-01	2027-01-20
3536	2	2026-09-01	2027-01-20
3537	1	2026-09-01	2027-01-20
3538	2	2026-09-01	2027-01-20
3539	1	2026-09-01	2027-01-20
3540	2	2026-09-01	2027-01-20
3541	1	2026-09-01	2027-01-20
3542	2	2026-09-01	2027-01-20
3543	1	2026-09-01	2027-01-20
3544	2	2026-09-01	2027-01-20
3545	1	2026-09-01	2027-01-20
3546	2	2026-09-01	2027-01-20
3547	1	2026-09-01	2027-01-20
3548	2	2026-09-01	2027-01-20
3549	1	2026-09-01	2027-01-20
3550	2	2026-09-01	2027-01-20
3551	1	2026-09-01	2027-01-20
3552	2	2026-09-01	2027-01-20
3553	1	2026-09-01	2027-01-20
3554	2	2026-09-01	2027-01-20
3555	1	2026-09-01	2027-01-20
3556	2	2026-09-01	2027-01-20
3557	1	2026-09-01	2027-01-20
3558	2	2026-09-01	2027-01-20
3559	1	2026-09-01	2027-01-20
3560	2	2026-09-01	2027-01-20
3561	1	2026-09-01	2027-01-20
3562	2	2026-09-01	2027-01-20
3563	1	2026-09-01	2027-01-20
3564	2	2026-09-01	2027-01-20
3565	1	2026-09-01	2027-01-20
3566	2	2026-09-01	2027-01-20
3567	1	2026-09-01	2027-01-20
3568	2	2026-09-01	2027-01-20
3569	1	2026-09-01	2027-01-20
3570	2	2026-09-01	2027-01-20
3571	1	2026-09-01	2027-01-20
3572	2	2026-09-01	2027-01-20
3573	1	2026-09-01	2027-01-20
3574	2	2026-09-01	2027-01-20
3575	1	2026-09-01	2027-01-20
3576	2	2026-09-01	2027-01-20
3577	1	2026-09-01	2027-01-20
3578	2	2026-09-01	2027-01-20
3579	1	2026-09-01	2027-01-20
3580	2	2026-09-01	2027-01-20
3581	1	2026-09-01	2027-01-20
3582	2	2026-09-01	2027-01-20
3583	1	2026-09-01	2027-01-20
3584	2	2026-09-01	2027-01-20
3585	1	2026-09-01	2027-01-20
3586	2	2026-09-01	2027-01-20
3587	1	2026-09-01	2027-01-20
3588	2	2026-09-01	2027-01-20
3589	1	2026-09-01	2027-01-20
3590	2	2026-09-01	2027-01-20
3591	1	2026-09-01	2027-01-20
3592	2	2026-09-01	2027-01-20
3593	1	2026-09-01	2027-01-20
3594	2	2026-09-01	2027-01-20
3595	1	2026-09-01	2027-01-20
3596	2	2026-09-01	2027-01-20
3597	1	2026-09-01	2027-01-20
3598	2	2026-09-01	2027-01-20
3599	1	2026-09-01	2027-01-20
3600	2	2026-09-01	2027-01-20
3601	1	2026-09-01	2027-01-20
3602	2	2026-09-01	2027-01-20
3603	1	2026-09-01	2027-01-20
3604	2	2026-09-01	2027-01-20
3605	1	2026-09-01	2027-01-20
3606	2	2026-09-01	2027-01-20
3607	1	2026-09-01	2027-01-20
3608	2	2026-09-01	2027-01-20
3609	1	2026-09-01	2027-01-20
3610	2	2026-09-01	2027-01-20
3611	1	2026-09-01	2027-01-20
3612	2	2026-09-01	2027-01-20
3613	1	2026-09-01	2027-01-20
3614	2	2026-09-01	2027-01-20
3615	1	2026-09-01	2027-01-20
3616	2	2026-09-01	2027-01-20
3617	1	2026-09-01	2027-01-20
3618	2	2026-09-01	2027-01-20
3619	1	2026-09-01	2027-01-20
3620	2	2026-09-01	2027-01-20
3621	1	2026-09-01	2027-01-20
3622	2	2026-09-01	2027-01-20
3623	1	2026-09-01	2027-01-20
3624	2	2026-09-01	2027-01-20
3625	1	2026-09-01	2027-01-20
3626	2	2026-09-01	2027-01-20
3627	1	2026-09-01	2027-01-20
3628	2	2026-09-01	2027-01-20
3629	1	2026-09-01	2027-01-20
3630	2	2026-09-01	2027-01-20
3631	1	2026-09-01	2027-01-20
3632	2	2026-09-01	2027-01-20
3633	1	2026-09-01	2027-01-20
3634	2	2026-09-01	2027-01-20
3635	1	2026-09-01	2027-01-20
3636	2	2026-09-01	2027-01-20
3637	1	2026-09-01	2027-01-20
3638	2	2026-09-01	2027-01-20
3639	1	2026-09-01	2027-01-20
3640	2	2026-09-01	2027-01-20
3641	1	2026-09-01	2027-01-20
3642	2	2026-09-01	2027-01-20
3643	1	2026-09-01	2027-01-20
3644	2	2026-09-01	2027-01-20
3645	1	2026-09-01	2027-01-20
3646	2	2026-09-01	2027-01-20
3647	1	2026-09-01	2027-01-20
3648	2	2026-09-01	2027-01-20
3649	1	2026-09-01	2027-01-20
3650	2	2026-09-01	2027-01-20
3651	1	2026-09-01	2027-01-20
3652	2	2026-09-01	2027-01-20
3653	1	2026-09-01	2027-01-20
3654	2	2026-09-01	2027-01-20
3655	1	2026-09-01	2027-01-20
3656	2	2026-09-01	2027-01-20
3657	1	2026-09-01	2027-01-20
3658	2	2026-09-01	2027-01-20
3659	1	2026-09-01	2027-01-20
3660	2	2026-09-01	2027-01-20
3661	1	2026-09-01	2027-01-20
3662	2	2026-09-01	2027-01-20
3663	1	2026-09-01	2027-01-20
3664	2	2026-09-01	2027-01-20
3665	1	2026-09-01	2027-01-20
3666	2	2026-09-01	2027-01-20
3667	1	2026-09-01	2027-01-20
3668	2	2026-09-01	2027-01-20
3669	1	2026-09-01	2027-01-20
3670	2	2026-09-01	2027-01-20
3671	1	2026-09-01	2027-01-20
3672	2	2026-09-01	2027-01-20
3673	1	2026-09-01	2027-01-20
3674	2	2026-09-01	2027-01-20
3675	1	2026-09-01	2027-01-20
3676	2	2026-09-01	2027-01-20
3677	1	2026-09-01	2027-01-20
3678	2	2026-09-01	2027-01-20
3679	1	2026-09-01	2027-01-20
3680	2	2026-09-01	2027-01-20
3681	1	2026-09-01	2027-01-20
3682	2	2026-09-01	2027-01-20
3683	1	2026-09-01	2027-01-20
3684	2	2026-09-01	2027-01-20
3685	1	2026-09-01	2027-01-20
3686	2	2026-09-01	2027-01-20
3687	1	2026-09-01	2027-01-20
3688	2	2026-09-01	2027-01-20
3689	1	2026-09-01	2027-01-20
3690	2	2026-09-01	2027-01-20
3691	1	2026-09-01	2027-01-20
3692	2	2026-09-01	2027-01-20
3693	1	2026-09-01	2027-01-20
3694	2	2026-09-01	2027-01-20
3695	1	2026-09-01	2027-01-20
3696	2	2026-09-01	2027-01-20
3697	1	2026-09-01	2027-01-20
3698	2	2026-09-01	2027-01-20
3699	1	2026-09-01	2027-01-20
3700	2	2026-09-01	2027-01-20
3701	1	2026-09-01	2027-01-20
3702	2	2026-09-01	2027-01-20
3703	1	2026-09-01	2027-01-20
3704	2	2026-09-01	2027-01-20
3705	1	2026-09-01	2027-01-20
3706	2	2026-09-01	2027-01-20
3707	1	2026-09-01	2027-01-20
3708	2	2026-09-01	2027-01-20
3709	1	2026-09-01	2027-01-20
3710	2	2026-09-01	2027-01-20
3711	1	2026-09-01	2027-01-20
3712	2	2026-09-01	2027-01-20
3713	1	2026-09-01	2027-01-20
3714	2	2026-09-01	2027-01-20
3715	1	2026-09-01	2027-01-20
3716	2	2026-09-01	2027-01-20
3717	1	2026-09-01	2027-01-20
3718	2	2026-09-01	2027-01-20
3719	1	2026-09-01	2027-01-20
3720	2	2026-09-01	2027-01-20
3721	1	2026-09-01	2027-01-20
3722	2	2026-09-01	2027-01-20
3723	1	2026-09-01	2027-01-20
3724	2	2026-09-01	2027-01-20
3725	1	2026-09-01	2027-01-20
3726	2	2026-09-01	2027-01-20
3727	1	2026-09-01	2027-01-20
3728	2	2026-09-01	2027-01-20
3729	1	2026-09-01	2027-01-20
3730	2	2026-09-01	2027-01-20
3731	1	2026-09-01	2027-01-20
3732	2	2026-09-01	2027-01-20
3733	1	2026-09-01	2027-01-20
3734	2	2026-09-01	2027-01-20
3735	1	2026-09-01	2027-01-20
3736	2	2026-09-01	2027-01-20
3737	1	2026-09-01	2027-01-20
3738	2	2026-09-01	2027-01-20
3739	1	2026-09-01	2027-01-20
3740	2	2026-09-01	2027-01-20
3741	1	2026-09-01	2027-01-20
3742	2	2026-09-01	2027-01-20
3743	1	2026-09-01	2027-01-20
3744	2	2026-09-01	2027-01-20
3745	1	2026-09-01	2027-01-20
3746	2	2026-09-01	2027-01-20
3747	1	2026-09-01	2027-01-20
3748	2	2026-09-01	2027-01-20
3749	1	2026-09-01	2027-01-20
3750	2	2026-09-01	2027-01-20
3751	1	2026-09-01	2027-01-20
3752	2	2026-09-01	2027-01-20
3753	1	2026-09-01	2027-01-20
3754	2	2026-09-01	2027-01-20
3755	1	2026-09-01	2027-01-20
3756	2	2026-09-01	2027-01-20
3757	1	2026-09-01	2027-01-20
3758	2	2026-09-01	2027-01-20
3759	1	2026-09-01	2027-01-20
3760	2	2026-09-01	2027-01-20
3761	1	2026-09-01	2027-01-20
3762	2	2026-09-01	2027-01-20
3763	1	2026-09-01	2027-01-20
3764	2	2026-09-01	2027-01-20
3765	1	2026-09-01	2027-01-20
3766	2	2026-09-01	2027-01-20
3767	1	2026-09-01	2027-01-20
3768	2	2026-09-01	2027-01-20
3769	1	2026-09-01	2027-01-20
3770	2	2026-09-01	2027-01-20
3771	1	2026-09-01	2027-01-20
3772	2	2026-09-01	2027-01-20
3773	1	2026-09-01	2027-01-20
3774	2	2026-09-01	2027-01-20
3775	1	2026-09-01	2027-01-20
3776	2	2026-09-01	2027-01-20
3777	1	2026-09-01	2027-01-20
3778	2	2026-09-01	2027-01-20
3779	1	2026-09-01	2027-01-20
3780	2	2026-09-01	2027-01-20
3781	1	2026-09-01	2027-01-20
3782	2	2026-09-01	2027-01-20
3783	1	2026-09-01	2027-01-20
3784	2	2026-09-01	2027-01-20
3785	1	2026-09-01	2027-01-20
3786	2	2026-09-01	2027-01-20
3787	1	2026-09-01	2027-01-20
3788	2	2026-09-01	2027-01-20
3789	1	2026-09-01	2027-01-20
3790	2	2026-09-01	2027-01-20
3791	1	2026-09-01	2027-01-20
3792	2	2026-09-01	2027-01-20
3793	1	2026-09-01	2027-01-20
3794	2	2026-09-01	2027-01-20
3795	1	2026-09-01	2027-01-20
3796	2	2026-09-01	2027-01-20
3797	1	2026-09-01	2027-01-20
3798	2	2026-09-01	2027-01-20
3799	1	2026-09-01	2027-01-20
3800	2	2026-09-01	2027-01-20
3801	1	2026-09-01	2027-01-20
3802	2	2026-09-01	2027-01-20
3803	1	2026-09-01	2027-01-20
3804	2	2026-09-01	2027-01-20
3805	1	2026-09-01	2027-01-20
3806	2	2026-09-01	2027-01-20
3807	1	2026-09-01	2027-01-20
3808	2	2026-09-01	2027-01-20
3809	1	2026-09-01	2027-01-20
3810	2	2026-09-01	2027-01-20
3811	1	2026-09-01	2027-01-20
3812	2	2026-09-01	2027-01-20
3813	1	2026-09-01	2027-01-20
3814	2	2026-09-01	2027-01-20
3815	1	2026-09-01	2027-01-20
3816	2	2026-09-01	2027-01-20
3817	1	2026-09-01	2027-01-20
3818	2	2026-09-01	2027-01-20
3819	1	2026-09-01	2027-01-20
3820	2	2026-09-01	2027-01-20
3821	1	2026-09-01	2027-01-20
3822	2	2026-09-01	2027-01-20
3823	1	2026-09-01	2027-01-20
3824	2	2026-09-01	2027-01-20
3825	1	2026-09-01	2027-01-20
3826	2	2026-09-01	2027-01-20
3827	1	2026-09-01	2027-01-20
3828	2	2026-09-01	2027-01-20
3829	1	2026-09-01	2027-01-20
3830	2	2026-09-01	2027-01-20
3831	1	2026-09-01	2027-01-20
3832	2	2026-09-01	2027-01-20
3833	1	2026-09-01	2027-01-20
3834	2	2026-09-01	2027-01-20
3835	1	2026-09-01	2027-01-20
3836	2	2026-09-01	2027-01-20
3837	1	2026-09-01	2027-01-20
3838	2	2026-09-01	2027-01-20
3839	1	2026-09-01	2027-01-20
3840	2	2026-09-01	2027-01-20
3841	1	2026-09-01	2027-01-20
3842	2	2026-09-01	2027-01-20
3843	1	2026-09-01	2027-01-20
3844	2	2026-09-01	2027-01-20
3845	1	2026-09-01	2027-01-20
3846	2	2026-09-01	2027-01-20
3847	1	2026-09-01	2027-01-20
3848	2	2026-09-01	2027-01-20
3849	1	2026-09-01	2027-01-20
3850	2	2026-09-01	2027-01-20
3851	1	2026-09-01	2027-01-20
3852	2	2026-09-01	2027-01-20
3853	1	2026-09-01	2027-01-20
3854	2	2026-09-01	2027-01-20
3855	1	2026-09-01	2027-01-20
3856	2	2026-09-01	2027-01-20
3857	1	2026-09-01	2027-01-20
3858	2	2026-09-01	2027-01-20
3859	1	2026-09-01	2027-01-20
3860	2	2026-09-01	2027-01-20
3861	1	2026-09-01	2027-01-20
3862	2	2026-09-01	2027-01-20
3863	1	2026-09-01	2027-01-20
3864	2	2026-09-01	2027-01-20
3865	1	2026-09-01	2027-01-20
3866	2	2026-09-01	2027-01-20
3867	1	2026-09-01	2027-01-20
3868	2	2026-09-01	2027-01-20
3869	1	2026-09-01	2027-01-20
3870	2	2026-09-01	2027-01-20
3871	1	2026-09-01	2027-01-20
3872	2	2026-09-01	2027-01-20
3873	1	2026-09-01	2027-01-20
3874	2	2026-09-01	2027-01-20
3875	1	2026-09-01	2027-01-20
3876	2	2026-09-01	2027-01-20
3877	1	2026-09-01	2027-01-20
3878	2	2026-09-01	2027-01-20
3879	1	2026-09-01	2027-01-20
3880	2	2026-09-01	2027-01-20
3881	1	2026-09-01	2027-01-20
3882	2	2026-09-01	2027-01-20
3883	1	2026-09-01	2027-01-20
3884	2	2026-09-01	2027-01-20
3885	1	2026-09-01	2027-01-20
3886	2	2026-09-01	2027-01-20
3887	1	2026-09-01	2027-01-20
3888	2	2026-09-01	2027-01-20
3889	1	2026-09-01	2027-01-20
3890	2	2026-09-01	2027-01-20
3891	1	2026-09-01	2027-01-20
3892	2	2026-09-01	2027-01-20
3893	1	2026-09-01	2027-01-20
3894	2	2026-09-01	2027-01-20
3895	1	2026-09-01	2027-01-20
3896	2	2026-09-01	2027-01-20
3897	1	2026-09-01	2027-01-20
3898	2	2026-09-01	2027-01-20
3899	1	2026-09-01	2027-01-20
3900	2	2026-09-01	2027-01-20
3901	1	2026-09-01	2027-01-20
3902	2	2026-09-01	2027-01-20
3903	1	2026-09-01	2027-01-20
3904	2	2026-09-01	2027-01-20
3905	1	2026-09-01	2027-01-20
3906	2	2026-09-01	2027-01-20
3907	1	2026-09-01	2027-01-20
3908	2	2026-09-01	2027-01-20
3909	1	2026-09-01	2027-01-20
3910	2	2026-09-01	2027-01-20
3911	1	2026-09-01	2027-01-20
3912	2	2026-09-01	2027-01-20
3913	1	2026-09-01	2027-01-20
3914	2	2026-09-01	2027-01-20
3915	1	2026-09-01	2027-01-20
3916	2	2026-09-01	2027-01-20
3917	1	2026-09-01	2027-01-20
3918	2	2026-09-01	2027-01-20
3919	1	2026-09-01	2027-01-20
3920	2	2026-09-01	2027-01-20
3921	1	2026-09-01	2027-01-20
3922	2	2026-09-01	2027-01-20
3923	1	2026-09-01	2027-01-20
3924	2	2026-09-01	2027-01-20
3925	1	2026-09-01	2027-01-20
3926	2	2026-09-01	2027-01-20
3927	1	2026-09-01	2027-01-20
3928	2	2026-09-01	2027-01-20
3929	1	2026-09-01	2027-01-20
3930	2	2026-09-01	2027-01-20
3931	1	2026-09-01	2027-01-20
3932	2	2026-09-01	2027-01-20
3933	1	2026-09-01	2027-01-20
3934	2	2026-09-01	2027-01-20
3935	1	2026-09-01	2027-01-20
3936	2	2026-09-01	2027-01-20
3937	1	2026-09-01	2027-01-20
3938	2	2026-09-01	2027-01-20
3939	1	2026-09-01	2027-01-20
3940	2	2026-09-01	2027-01-20
3941	1	2026-09-01	2027-01-20
3942	2	2026-09-01	2027-01-20
3943	1	2026-09-01	2027-01-20
3944	2	2026-09-01	2027-01-20
3945	1	2026-09-01	2027-01-20
3946	2	2026-09-01	2027-01-20
3947	1	2026-09-01	2027-01-20
3948	2	2026-09-01	2027-01-20
3949	1	2026-09-01	2027-01-20
3950	2	2026-09-01	2027-01-20
3951	1	2026-09-01	2027-01-20
3952	2	2026-09-01	2027-01-20
3953	1	2026-09-01	2027-01-20
3954	2	2026-09-01	2027-01-20
3955	1	2026-09-01	2027-01-20
3956	2	2026-09-01	2027-01-20
3957	1	2026-09-01	2027-01-20
3958	2	2026-09-01	2027-01-20
3959	1	2026-09-01	2027-01-20
3960	2	2026-09-01	2027-01-20
3961	1	2026-09-01	2027-01-20
3962	2	2026-09-01	2027-01-20
3963	1	2026-09-01	2027-01-20
3964	2	2026-09-01	2027-01-20
3965	1	2026-09-01	2027-01-20
3966	2	2026-09-01	2027-01-20
3967	1	2026-09-01	2027-01-20
3968	2	2026-09-01	2027-01-20
3969	1	2026-09-01	2027-01-20
3970	2	2026-09-01	2027-01-20
3971	1	2026-09-01	2027-01-20
3972	2	2026-09-01	2027-01-20
3973	1	2026-09-01	2027-01-20
3974	2	2026-09-01	2027-01-20
3975	1	2026-09-01	2027-01-20
3976	2	2026-09-01	2027-01-20
3977	1	2026-09-01	2027-01-20
3978	2	2026-09-01	2027-01-20
3979	1	2026-09-01	2027-01-20
3980	2	2026-09-01	2027-01-20
3981	1	2026-09-01	2027-01-20
3982	2	2026-09-01	2027-01-20
3983	1	2026-09-01	2027-01-20
3984	2	2026-09-01	2027-01-20
3985	1	2026-09-01	2027-01-20
3986	2	2026-09-01	2027-01-20
3987	1	2026-09-01	2027-01-20
3988	2	2026-09-01	2027-01-20
3989	1	2026-09-01	2027-01-20
3990	2	2026-09-01	2027-01-20
3991	1	2026-09-01	2027-01-20
3992	2	2026-09-01	2027-01-20
3993	1	2026-09-01	2027-01-20
3994	2	2026-09-01	2027-01-20
3995	1	2026-09-01	2027-01-20
3996	2	2026-09-01	2027-01-20
3997	1	2026-09-01	2027-01-20
3998	2	2026-09-01	2027-01-20
3999	1	2026-09-01	2027-01-20
4000	2	2026-09-01	2027-01-20
4001	1	2026-09-01	2027-01-20
4002	2	2026-09-01	2027-01-20
4003	1	2026-09-01	2027-01-20
4004	2	2026-09-01	2027-01-20
4005	1	2026-09-01	2027-01-20
4006	2	2026-09-01	2027-01-20
4007	1	2026-09-01	2027-01-20
4008	2	2026-09-01	2027-01-20
4009	1	2026-09-01	2027-01-20
4010	2	2026-09-01	2027-01-20
4011	1	2026-09-01	2027-01-20
4012	2	2026-09-01	2027-01-20
4013	1	2026-09-01	2027-01-20
4014	2	2026-09-01	2027-01-20
4015	1	2026-09-01	2027-01-20
4016	2	2026-09-01	2027-01-20
4017	1	2026-09-01	2027-01-20
4018	2	2026-09-01	2027-01-20
4019	1	2026-09-01	2027-01-20
4020	2	2026-09-01	2027-01-20
4021	1	2026-09-01	2027-01-20
4022	2	2026-09-01	2027-01-20
4023	1	2026-09-01	2027-01-20
4024	2	2026-09-01	2027-01-20
4025	1	2026-09-01	2027-01-20
4026	2	2026-09-01	2027-01-20
4027	1	2026-09-01	2027-01-20
4028	2	2026-09-01	2027-01-20
4029	1	2026-09-01	2027-01-20
4030	2	2026-09-01	2027-01-20
4031	1	2026-09-01	2027-01-20
4032	2	2026-09-01	2027-01-20
4033	1	2026-09-01	2027-01-20
4034	2	2026-09-01	2027-01-20
4035	1	2026-09-01	2027-01-20
4036	2	2026-09-01	2027-01-20
4037	1	2026-09-01	2027-01-20
4038	2	2026-09-01	2027-01-20
4039	1	2026-09-01	2027-01-20
4040	2	2026-09-01	2027-01-20
4041	1	2026-09-01	2027-01-20
4042	2	2026-09-01	2027-01-20
4043	1	2026-09-01	2027-01-20
4044	2	2026-09-01	2027-01-20
4045	1	2026-09-01	2027-01-20
4046	2	2026-09-01	2027-01-20
4047	1	2026-09-01	2027-01-20
4048	2	2026-09-01	2027-01-20
4049	1	2026-09-01	2027-01-20
4050	2	2026-09-01	2027-01-20
4051	1	2026-09-01	2027-01-20
4052	2	2026-09-01	2027-01-20
4053	1	2026-09-01	2027-01-20
4054	2	2026-09-01	2027-01-20
4055	1	2026-09-01	2027-01-20
4056	2	2026-09-01	2027-01-20
4057	1	2026-09-01	2027-01-20
4058	2	2026-09-01	2027-01-20
4059	1	2026-09-01	2027-01-20
4060	2	2026-09-01	2027-01-20
4061	1	2026-09-01	2027-01-20
4062	2	2026-09-01	2027-01-20
4063	1	2026-09-01	2027-01-20
4064	2	2026-09-01	2027-01-20
4065	1	2026-09-01	2027-01-20
4066	2	2026-09-01	2027-01-20
4067	1	2026-09-01	2027-01-20
4068	2	2026-09-01	2027-01-20
4069	1	2026-09-01	2027-01-20
4070	2	2026-09-01	2027-01-20
4071	1	2026-09-01	2027-01-20
4072	2	2026-09-01	2027-01-20
4073	1	2026-09-01	2027-01-20
4074	2	2026-09-01	2027-01-20
4075	1	2026-09-01	2027-01-20
4076	2	2026-09-01	2027-01-20
4077	1	2026-09-01	2027-01-20
4078	2	2026-09-01	2027-01-20
4079	1	2026-09-01	2027-01-20
4080	2	2026-09-01	2027-01-20
4081	1	2026-09-01	2027-01-20
4082	2	2026-09-01	2027-01-20
4083	1	2026-09-01	2027-01-20
4084	2	2026-09-01	2027-01-20
4085	1	2026-09-01	2027-01-20
4086	2	2026-09-01	2027-01-20
4087	1	2026-09-01	2027-01-20
4088	2	2026-09-01	2027-01-20
4089	1	2026-09-01	2027-01-20
4090	2	2026-09-01	2027-01-20
4091	1	2026-09-01	2027-01-20
4092	2	2026-09-01	2027-01-20
4093	1	2026-09-01	2027-01-20
4094	2	2026-09-01	2027-01-20
4095	1	2026-09-01	2027-01-20
4096	2	2026-09-01	2027-01-20
4097	1	2026-09-01	2027-01-20
4098	2	2026-09-01	2027-01-20
4099	1	2026-09-01	2027-01-20
4100	2	2026-09-01	2027-01-20
4101	1	2026-09-01	2027-01-20
4102	2	2026-09-01	2027-01-20
4103	1	2026-09-01	2027-01-20
4104	2	2026-09-01	2027-01-20
4105	1	2026-09-01	2027-01-20
4106	2	2026-09-01	2027-01-20
4107	1	2026-09-01	2027-01-20
4108	2	2026-09-01	2027-01-20
4109	1	2026-09-01	2027-01-20
4110	2	2026-09-01	2027-01-20
4111	1	2026-09-01	2027-01-20
4112	2	2026-09-01	2027-01-20
4113	1	2026-09-01	2027-01-20
4114	2	2026-09-01	2027-01-20
4115	1	2026-09-01	2027-01-20
4116	2	2026-09-01	2027-01-20
4117	1	2026-09-01	2027-01-20
4118	2	2026-09-01	2027-01-20
4119	1	2026-09-01	2027-01-20
4120	2	2026-09-01	2027-01-20
4121	1	2026-09-01	2027-01-20
4122	2	2026-09-01	2027-01-20
4123	1	2026-09-01	2027-01-20
4124	2	2026-09-01	2027-01-20
4125	1	2026-09-01	2027-01-20
4126	2	2026-09-01	2027-01-20
4127	1	2026-09-01	2027-01-20
4128	2	2026-09-01	2027-01-20
4129	1	2026-09-01	2027-01-20
4130	2	2026-09-01	2027-01-20
4131	1	2026-09-01	2027-01-20
4132	2	2026-09-01	2027-01-20
4133	1	2026-09-01	2027-01-20
4134	2	2026-09-01	2027-01-20
4135	1	2026-09-01	2027-01-20
4136	2	2026-09-01	2027-01-20
4137	1	2026-09-01	2027-01-20
4138	2	2026-09-01	2027-01-20
4139	1	2026-09-01	2027-01-20
4140	2	2026-09-01	2027-01-20
4141	1	2026-09-01	2027-01-20
4142	2	2026-09-01	2027-01-20
4143	1	2026-09-01	2027-01-20
4144	2	2026-09-01	2027-01-20
4145	1	2026-09-01	2027-01-20
4146	2	2026-09-01	2027-01-20
4147	1	2026-09-01	2027-01-20
4148	2	2026-09-01	2027-01-20
4149	1	2026-09-01	2027-01-20
4150	2	2026-09-01	2027-01-20
4151	1	2026-09-01	2027-01-20
4152	2	2026-09-01	2027-01-20
4153	1	2026-09-01	2027-01-20
4154	2	2026-09-01	2027-01-20
4155	1	2026-09-01	2027-01-20
4156	2	2026-09-01	2027-01-20
4157	1	2026-09-01	2027-01-20
4158	2	2026-09-01	2027-01-20
4159	1	2026-09-01	2027-01-20
4160	2	2026-09-01	2027-01-20
4161	1	2026-09-01	2027-01-20
4162	2	2026-09-01	2027-01-20
4163	1	2026-09-01	2027-01-20
4164	2	2026-09-01	2027-01-20
4165	1	2026-09-01	2027-01-20
4166	2	2026-09-01	2027-01-20
4167	1	2026-09-01	2027-01-20
4168	2	2026-09-01	2027-01-20
4169	1	2026-09-01	2027-01-20
4170	2	2026-09-01	2027-01-20
4171	1	2026-09-01	2027-01-20
4172	2	2026-09-01	2027-01-20
4173	1	2026-09-01	2027-01-20
4174	2	2026-09-01	2027-01-20
4175	1	2026-09-01	2027-01-20
4176	2	2026-09-01	2027-01-20
4177	1	2026-09-01	2027-01-20
4178	2	2026-09-01	2027-01-20
4179	1	2026-09-01	2027-01-20
4180	2	2026-09-01	2027-01-20
4181	1	2026-09-01	2027-01-20
4182	2	2026-09-01	2027-01-20
4183	1	2026-09-01	2027-01-20
4184	2	2026-09-01	2027-01-20
4185	1	2026-09-01	2027-01-20
4186	2	2026-09-01	2027-01-20
4187	1	2026-09-01	2027-01-20
4188	2	2026-09-01	2027-01-20
4189	1	2026-09-01	2027-01-20
4190	2	2026-09-01	2027-01-20
4191	1	2026-09-01	2027-01-20
4192	2	2026-09-01	2027-01-20
4193	1	2026-09-01	2027-01-20
4194	2	2026-09-01	2027-01-20
4195	1	2026-09-01	2027-01-20
4196	2	2026-09-01	2027-01-20
4197	1	2026-09-01	2027-01-20
4198	2	2026-09-01	2027-01-20
4199	1	2026-09-01	2027-01-20
4200	2	2026-09-01	2027-01-20
4201	1	2026-09-01	2027-01-20
4202	2	2026-09-01	2027-01-20
4203	1	2026-09-01	2027-01-20
4204	2	2026-09-01	2027-01-20
4205	1	2026-09-01	2027-01-20
4206	2	2026-09-01	2027-01-20
4207	1	2026-09-01	2027-01-20
4208	2	2026-09-01	2027-01-20
4209	1	2026-09-01	2027-01-20
4210	2	2026-09-01	2027-01-20
4211	1	2026-09-01	2027-01-20
4212	2	2026-09-01	2027-01-20
4213	1	2026-09-01	2027-01-20
4214	2	2026-09-01	2027-01-20
4215	1	2026-09-01	2027-01-20
4216	2	2026-09-01	2027-01-20
4217	1	2026-09-01	2027-01-20
4218	2	2026-09-01	2027-01-20
4219	1	2026-09-01	2027-01-20
4220	2	2026-09-01	2027-01-20
4221	1	2026-09-01	2027-01-20
4222	2	2026-09-01	2027-01-20
4223	1	2026-09-01	2027-01-20
4224	2	2026-09-01	2027-01-20
4225	1	2026-09-01	2027-01-20
4226	2	2026-09-01	2027-01-20
4227	1	2026-09-01	2027-01-20
4228	2	2026-09-01	2027-01-20
4229	1	2026-09-01	2027-01-20
4230	2	2026-09-01	2027-01-20
4231	1	2026-09-01	2027-01-20
4232	2	2026-09-01	2027-01-20
4233	1	2026-09-01	2027-01-20
4234	2	2026-09-01	2027-01-20
4235	1	2026-09-01	2027-01-20
4236	2	2026-09-01	2027-01-20
4237	1	2026-09-01	2027-01-20
4238	2	2026-09-01	2027-01-20
4239	1	2026-09-01	2027-01-20
4240	2	2026-09-01	2027-01-20
4241	1	2026-09-01	2027-01-20
4242	2	2026-09-01	2027-01-20
4243	1	2026-09-01	2027-01-20
4244	2	2026-09-01	2027-01-20
4245	1	2026-09-01	2027-01-20
4246	2	2026-09-01	2027-01-20
4247	1	2026-09-01	2027-01-20
4248	2	2026-09-01	2027-01-20
4249	1	2026-09-01	2027-01-20
4250	2	2026-09-01	2027-01-20
4251	1	2026-09-01	2027-01-20
4252	2	2026-09-01	2027-01-20
4253	1	2026-09-01	2027-01-20
4254	2	2026-09-01	2027-01-20
4255	1	2026-09-01	2027-01-20
4256	2	2026-09-01	2027-01-20
4257	1	2026-09-01	2027-01-20
4258	2	2026-09-01	2027-01-20
4259	1	2026-09-01	2027-01-20
4260	2	2026-09-01	2027-01-20
4261	1	2026-09-01	2027-01-20
4262	2	2026-09-01	2027-01-20
4263	1	2026-09-01	2027-01-20
4264	2	2026-09-01	2027-01-20
4265	1	2026-09-01	2027-01-20
4266	2	2026-09-01	2027-01-20
4267	1	2026-09-01	2027-01-20
4268	2	2026-09-01	2027-01-20
4269	1	2026-09-01	2027-01-20
4270	2	2026-09-01	2027-01-20
4271	1	2026-09-01	2027-01-20
4272	2	2026-09-01	2027-01-20
4273	1	2026-09-01	2027-01-20
4274	2	2026-09-01	2027-01-20
4275	1	2026-09-01	2027-01-20
4276	2	2026-09-01	2027-01-20
4277	1	2026-09-01	2027-01-20
4278	2	2026-09-01	2027-01-20
4279	1	2026-09-01	2027-01-20
4280	2	2026-09-01	2027-01-20
4281	1	2026-09-01	2027-01-20
4282	2	2026-09-01	2027-01-20
4283	1	2026-09-01	2027-01-20
4284	2	2026-09-01	2027-01-20
4285	1	2026-09-01	2027-01-20
4286	2	2026-09-01	2027-01-20
4287	1	2026-09-01	2027-01-20
4288	2	2026-09-01	2027-01-20
4289	1	2026-09-01	2027-01-20
4290	2	2026-09-01	2027-01-20
4291	1	2026-09-01	2027-01-20
4292	2	2026-09-01	2027-01-20
4293	1	2026-09-01	2027-01-20
4294	2	2026-09-01	2027-01-20
4295	1	2026-09-01	2027-01-20
4296	2	2026-09-01	2027-01-20
4297	1	2026-09-01	2027-01-20
4298	2	2026-09-01	2027-01-20
4299	1	2026-09-01	2027-01-20
4300	2	2026-09-01	2027-01-20
4301	1	2026-09-01	2027-01-20
4302	2	2026-09-01	2027-01-20
4303	1	2026-09-01	2027-01-20
4304	2	2026-09-01	2027-01-20
4305	1	2026-09-01	2027-01-20
4306	2	2026-09-01	2027-01-20
4307	1	2026-09-01	2027-01-20
4308	2	2026-09-01	2027-01-20
4309	1	2026-09-01	2027-01-20
4310	2	2026-09-01	2027-01-20
4311	1	2026-09-01	2027-01-20
4312	2	2026-09-01	2027-01-20
4313	1	2026-09-01	2027-01-20
4314	2	2026-09-01	2027-01-20
4315	1	2026-09-01	2027-01-20
4316	2	2026-09-01	2027-01-20
4317	1	2026-09-01	2027-01-20
4318	2	2026-09-01	2027-01-20
4319	1	2026-09-01	2027-01-20
4320	2	2026-09-01	2027-01-20
4321	1	2026-09-01	2027-01-20
4322	2	2026-09-01	2027-01-20
4323	1	2026-09-01	2027-01-20
4324	2	2026-09-01	2027-01-20
4325	1	2026-09-01	2027-01-20
4326	2	2026-09-01	2027-01-20
4327	1	2026-09-01	2027-01-20
4328	2	2026-09-01	2027-01-20
4329	1	2026-09-01	2027-01-20
4330	2	2026-09-01	2027-01-20
4331	1	2026-09-01	2027-01-20
4332	2	2026-09-01	2027-01-20
4333	1	2026-09-01	2027-01-20
4334	2	2026-09-01	2027-01-20
4335	1	2026-09-01	2027-01-20
4336	2	2026-09-01	2027-01-20
4337	1	2026-09-01	2027-01-20
4338	2	2026-09-01	2027-01-20
4339	1	2026-09-01	2027-01-20
4340	2	2026-09-01	2027-01-20
4341	1	2026-09-01	2027-01-20
4342	2	2026-09-01	2027-01-20
4343	1	2026-09-01	2027-01-20
4344	2	2026-09-01	2027-01-20
4345	1	2026-09-01	2027-01-20
4346	2	2026-09-01	2027-01-20
4347	1	2026-09-01	2027-01-20
4348	2	2026-09-01	2027-01-20
4349	1	2026-09-01	2027-01-20
4350	2	2026-09-01	2027-01-20
4351	1	2026-09-01	2027-01-20
4352	2	2026-09-01	2027-01-20
4353	1	2026-09-01	2027-01-20
4354	2	2026-09-01	2027-01-20
4355	1	2026-09-01	2027-01-20
4356	2	2026-09-01	2027-01-20
4357	1	2026-09-01	2027-01-20
4358	2	2026-09-01	2027-01-20
4359	1	2026-09-01	2027-01-20
4360	2	2026-09-01	2027-01-20
4361	1	2026-09-01	2027-01-20
4362	2	2026-09-01	2027-01-20
4363	1	2026-09-01	2027-01-20
4364	2	2026-09-01	2027-01-20
4365	1	2026-09-01	2027-01-20
4366	2	2026-09-01	2027-01-20
4367	1	2026-09-01	2027-01-20
4368	2	2026-09-01	2027-01-20
4369	1	2026-09-01	2027-01-20
4370	2	2026-09-01	2027-01-20
4371	1	2026-09-01	2027-01-20
4372	2	2026-09-01	2027-01-20
4373	1	2026-09-01	2027-01-20
4374	2	2026-09-01	2027-01-20
4375	1	2026-09-01	2027-01-20
4376	2	2026-09-01	2027-01-20
4377	1	2026-09-01	2027-01-20
4378	2	2026-09-01	2027-01-20
4379	1	2026-09-01	2027-01-20
4380	2	2026-09-01	2027-01-20
4381	1	2026-09-01	2027-01-20
4382	2	2026-09-01	2027-01-20
4383	1	2026-09-01	2027-01-20
4384	2	2026-09-01	2027-01-20
4385	1	2026-09-01	2027-01-20
4386	2	2026-09-01	2027-01-20
4387	1	2026-09-01	2027-01-20
4388	2	2026-09-01	2027-01-20
4389	1	2026-09-01	2027-01-20
4390	2	2026-09-01	2027-01-20
4391	1	2026-09-01	2027-01-20
4392	2	2026-09-01	2027-01-20
4393	1	2026-09-01	2027-01-20
4394	2	2026-09-01	2027-01-20
4395	1	2026-09-01	2027-01-20
4396	2	2026-09-01	2027-01-20
4397	1	2026-09-01	2027-01-20
4398	2	2026-09-01	2027-01-20
4399	1	2026-09-01	2027-01-20
4400	2	2026-09-01	2027-01-20
4401	1	2026-09-01	2027-01-20
4402	2	2026-09-01	2027-01-20
4403	1	2026-09-01	2027-01-20
4404	2	2026-09-01	2027-01-20
4405	1	2026-09-01	2027-01-20
4406	2	2026-09-01	2027-01-20
4407	1	2026-09-01	2027-01-20
4408	2	2026-09-01	2027-01-20
4409	1	2026-09-01	2027-01-20
4410	2	2026-09-01	2027-01-20
4411	1	2026-09-01	2027-01-20
4412	2	2026-09-01	2027-01-20
4413	1	2026-09-01	2027-01-20
4414	2	2026-09-01	2027-01-20
4415	1	2026-09-01	2027-01-20
4416	2	2026-09-01	2027-01-20
4417	1	2026-09-01	2027-01-20
4418	2	2026-09-01	2027-01-20
4419	1	2026-09-01	2027-01-20
4420	2	2026-09-01	2027-01-20
4421	1	2026-09-01	2027-01-20
4422	2	2026-09-01	2027-01-20
4423	1	2026-09-01	2027-01-20
4424	2	2026-09-01	2027-01-20
4425	1	2026-09-01	2027-01-20
4426	2	2026-09-01	2027-01-20
4427	1	2026-09-01	2027-01-20
4428	2	2026-09-01	2027-01-20
4429	1	2026-09-01	2027-01-20
4430	2	2026-09-01	2027-01-20
4431	1	2026-09-01	2027-01-20
4432	2	2026-09-01	2027-01-20
4433	1	2026-09-01	2027-01-20
4434	2	2026-09-01	2027-01-20
4435	1	2026-09-01	2027-01-20
4436	2	2026-09-01	2027-01-20
4437	1	2026-09-01	2027-01-20
4438	2	2026-09-01	2027-01-20
4439	1	2026-09-01	2027-01-20
4440	2	2026-09-01	2027-01-20
4441	1	2026-09-01	2027-01-20
4442	2	2026-09-01	2027-01-20
4443	1	2026-09-01	2027-01-20
4444	2	2026-09-01	2027-01-20
4445	1	2026-09-01	2027-01-20
4446	2	2026-09-01	2027-01-20
4447	1	2026-09-01	2027-01-20
4448	2	2026-09-01	2027-01-20
4449	1	2026-09-01	2027-01-20
4450	2	2026-09-01	2027-01-20
4451	1	2026-09-01	2027-01-20
4452	2	2026-09-01	2027-01-20
4453	1	2026-09-01	2027-01-20
4454	2	2026-09-01	2027-01-20
4455	1	2026-09-01	2027-01-20
4456	2	2026-09-01	2027-01-20
4457	1	2026-09-01	2027-01-20
4458	2	2026-09-01	2027-01-20
4459	1	2026-09-01	2027-01-20
4460	2	2026-09-01	2027-01-20
4461	1	2026-09-01	2027-01-20
4462	2	2026-09-01	2027-01-20
4463	1	2026-09-01	2027-01-20
4464	2	2026-09-01	2027-01-20
4465	1	2026-09-01	2027-01-20
4466	2	2026-09-01	2027-01-20
4467	1	2026-09-01	2027-01-20
4468	2	2026-09-01	2027-01-20
4469	1	2026-09-01	2027-01-20
4470	2	2026-09-01	2027-01-20
4471	1	2026-09-01	2027-01-20
4472	2	2026-09-01	2027-01-20
4473	1	2026-09-01	2027-01-20
4474	2	2026-09-01	2027-01-20
4475	1	2026-09-01	2027-01-20
4476	2	2026-09-01	2027-01-20
4477	1	2026-09-01	2027-01-20
4478	2	2026-09-01	2027-01-20
4479	1	2026-09-01	2027-01-20
4480	2	2026-09-01	2027-01-20
4481	1	2026-09-01	2027-01-20
4482	2	2026-09-01	2027-01-20
4483	1	2026-09-01	2027-01-20
4484	2	2026-09-01	2027-01-20
4485	1	2026-09-01	2027-01-20
4486	2	2026-09-01	2027-01-20
4487	1	2026-09-01	2027-01-20
4488	2	2026-09-01	2027-01-20
4489	1	2026-09-01	2027-01-20
4490	2	2026-09-01	2027-01-20
4491	1	2026-09-01	2027-01-20
4492	2	2026-09-01	2027-01-20
4493	1	2026-09-01	2027-01-20
4494	2	2026-09-01	2027-01-20
4495	1	2026-09-01	2027-01-20
4496	2	2026-09-01	2027-01-20
4497	1	2026-09-01	2027-01-20
4498	2	2026-09-01	2027-01-20
4499	1	2026-09-01	2027-01-20
4500	2	2026-09-01	2027-01-20
4501	1	2026-09-01	2027-01-20
4502	2	2026-09-01	2027-01-20
4503	1	2026-09-01	2027-01-20
4504	2	2026-09-01	2027-01-20
4505	1	2026-09-01	2027-01-20
4506	2	2026-09-01	2027-01-20
4507	1	2026-09-01	2027-01-20
4508	2	2026-09-01	2027-01-20
4509	1	2026-09-01	2027-01-20
4510	2	2026-09-01	2027-01-20
4511	1	2026-09-01	2027-01-20
4512	2	2026-09-01	2027-01-20
4513	1	2026-09-01	2027-01-20
4514	2	2026-09-01	2027-01-20
4515	1	2026-09-01	2027-01-20
4516	2	2026-09-01	2027-01-20
4517	1	2026-09-01	2027-01-20
4518	2	2026-09-01	2027-01-20
4519	1	2026-09-01	2027-01-20
4520	2	2026-09-01	2027-01-20
4521	1	2026-09-01	2027-01-20
4522	2	2026-09-01	2027-01-20
4523	1	2026-09-01	2027-01-20
4524	2	2026-09-01	2027-01-20
4525	1	2026-09-01	2027-01-20
4526	2	2026-09-01	2027-01-20
4527	1	2026-09-01	2027-01-20
4528	2	2026-09-01	2027-01-20
4529	1	2026-09-01	2027-01-20
4530	2	2026-09-01	2027-01-20
4531	1	2026-09-01	2027-01-20
4532	2	2026-09-01	2027-01-20
4533	1	2026-09-01	2027-01-20
4534	2	2026-09-01	2027-01-20
4535	1	2026-09-01	2027-01-20
4536	2	2026-09-01	2027-01-20
4537	1	2026-09-01	2027-01-20
4538	2	2026-09-01	2027-01-20
4539	1	2026-09-01	2027-01-20
4540	2	2026-09-01	2027-01-20
4541	1	2026-09-01	2027-01-20
4542	2	2026-09-01	2027-01-20
4543	1	2026-09-01	2027-01-20
4544	2	2026-09-01	2027-01-20
4545	1	2026-09-01	2027-01-20
4546	2	2026-09-01	2027-01-20
4547	1	2026-09-01	2027-01-20
4548	2	2026-09-01	2027-01-20
4549	1	2026-09-01	2027-01-20
4550	2	2026-09-01	2027-01-20
4551	1	2026-09-01	2027-01-20
4552	2	2026-09-01	2027-01-20
4553	1	2026-09-01	2027-01-20
4554	2	2026-09-01	2027-01-20
4555	1	2026-09-01	2027-01-20
4556	2	2026-09-01	2027-01-20
4557	1	2026-09-01	2027-01-20
4558	2	2026-09-01	2027-01-20
4559	1	2026-09-01	2027-01-20
4560	2	2026-09-01	2027-01-20
4561	1	2026-09-01	2027-01-20
4562	2	2026-09-01	2027-01-20
4563	1	2026-09-01	2027-01-20
4564	2	2026-09-01	2027-01-20
4565	1	2026-09-01	2027-01-20
4566	2	2026-09-01	2027-01-20
4567	1	2026-09-01	2027-01-20
4568	2	2026-09-01	2027-01-20
4569	1	2026-09-01	2027-01-20
4570	2	2026-09-01	2027-01-20
4571	1	2026-09-01	2027-01-20
4572	2	2026-09-01	2027-01-20
4573	1	2026-09-01	2027-01-20
4574	2	2026-09-01	2027-01-20
4575	1	2026-09-01	2027-01-20
4576	2	2026-09-01	2027-01-20
4577	1	2026-09-01	2027-01-20
4578	2	2026-09-01	2027-01-20
4579	1	2026-09-01	2027-01-20
4580	2	2026-09-01	2027-01-20
4581	1	2026-09-01	2027-01-20
4582	2	2026-09-01	2027-01-20
4583	1	2026-09-01	2027-01-20
4584	2	2026-09-01	2027-01-20
4585	1	2026-09-01	2027-01-20
4586	2	2026-09-01	2027-01-20
4587	1	2026-09-01	2027-01-20
4588	2	2026-09-01	2027-01-20
4589	1	2026-09-01	2027-01-20
4590	2	2026-09-01	2027-01-20
4591	1	2026-09-01	2027-01-20
4592	2	2026-09-01	2027-01-20
4593	1	2026-09-01	2027-01-20
4594	2	2026-09-01	2027-01-20
4595	1	2026-09-01	2027-01-20
4596	2	2026-09-01	2027-01-20
4597	1	2026-09-01	2027-01-20
4598	2	2026-09-01	2027-01-20
4599	1	2026-09-01	2027-01-20
4600	2	2026-09-01	2027-01-20
4601	1	2026-09-01	2027-01-20
4602	2	2026-09-01	2027-01-20
4603	1	2026-09-01	2027-01-20
4604	2	2026-09-01	2027-01-20
4605	1	2026-09-01	2027-01-20
4606	2	2026-09-01	2027-01-20
4607	1	2026-09-01	2027-01-20
4608	2	2026-09-01	2027-01-20
4609	1	2026-09-01	2027-01-20
4610	2	2026-09-01	2027-01-20
4611	1	2026-09-01	2027-01-20
4612	2	2026-09-01	2027-01-20
4613	1	2026-09-01	2027-01-20
4614	2	2026-09-01	2027-01-20
4615	1	2026-09-01	2027-01-20
4616	2	2026-09-01	2027-01-20
4617	1	2026-09-01	2027-01-20
4618	2	2026-09-01	2027-01-20
4619	1	2026-09-01	2027-01-20
4620	2	2026-09-01	2027-01-20
4621	1	2026-09-01	2027-01-20
4622	2	2026-09-01	2027-01-20
4623	1	2026-09-01	2027-01-20
4624	2	2026-09-01	2027-01-20
4625	1	2026-09-01	2027-01-20
4626	2	2026-09-01	2027-01-20
4627	1	2026-09-01	2027-01-20
4628	2	2026-09-01	2027-01-20
4629	1	2026-09-01	2027-01-20
4630	2	2026-09-01	2027-01-20
4631	1	2026-09-01	2027-01-20
4632	2	2026-09-01	2027-01-20
4633	1	2026-09-01	2027-01-20
4634	2	2026-09-01	2027-01-20
4635	1	2026-09-01	2027-01-20
4636	2	2026-09-01	2027-01-20
4637	1	2026-09-01	2027-01-20
4638	2	2026-09-01	2027-01-20
4639	1	2026-09-01	2027-01-20
4640	2	2026-09-01	2027-01-20
4641	1	2026-09-01	2027-01-20
4642	2	2026-09-01	2027-01-20
4643	1	2026-09-01	2027-01-20
4644	2	2026-09-01	2027-01-20
4645	1	2026-09-01	2027-01-20
4646	2	2026-09-01	2027-01-20
4647	1	2026-09-01	2027-01-20
4648	2	2026-09-01	2027-01-20
4649	1	2026-09-01	2027-01-20
4650	2	2026-09-01	2027-01-20
4651	1	2026-09-01	2027-01-20
4652	2	2026-09-01	2027-01-20
4653	1	2026-09-01	2027-01-20
4654	2	2026-09-01	2027-01-20
4655	1	2026-09-01	2027-01-20
4656	2	2026-09-01	2027-01-20
4657	1	2026-09-01	2027-01-20
4658	2	2026-09-01	2027-01-20
4659	1	2026-09-01	2027-01-20
4660	2	2026-09-01	2027-01-20
4661	1	2026-09-01	2027-01-20
4662	2	2026-09-01	2027-01-20
4663	1	2026-09-01	2027-01-20
4664	2	2026-09-01	2027-01-20
4665	1	2026-09-01	2027-01-20
4666	2	2026-09-01	2027-01-20
4667	1	2026-09-01	2027-01-20
4668	2	2026-09-01	2027-01-20
4669	1	2026-09-01	2027-01-20
4670	2	2026-09-01	2027-01-20
4671	1	2026-09-01	2027-01-20
4672	2	2026-09-01	2027-01-20
4673	1	2026-09-01	2027-01-20
4674	2	2026-09-01	2027-01-20
4675	1	2026-09-01	2027-01-20
4676	2	2026-09-01	2027-01-20
4677	1	2026-09-01	2027-01-20
4678	2	2026-09-01	2027-01-20
4679	1	2026-09-01	2027-01-20
4680	2	2026-09-01	2027-01-20
4681	1	2026-09-01	2027-01-20
4682	2	2026-09-01	2027-01-20
4683	1	2026-09-01	2027-01-20
4684	2	2026-09-01	2027-01-20
4685	1	2026-09-01	2027-01-20
4686	2	2026-09-01	2027-01-20
4687	1	2026-09-01	2027-01-20
4688	2	2026-09-01	2027-01-20
4689	1	2026-09-01	2027-01-20
4690	2	2026-09-01	2027-01-20
4691	1	2026-09-01	2027-01-20
4692	2	2026-09-01	2027-01-20
4693	1	2026-09-01	2027-01-20
4694	2	2026-09-01	2027-01-20
4695	1	2026-09-01	2027-01-20
4696	2	2026-09-01	2027-01-20
4697	1	2026-09-01	2027-01-20
4698	2	2026-09-01	2027-01-20
4699	1	2026-09-01	2027-01-20
4700	2	2026-09-01	2027-01-20
4701	1	2026-09-01	2027-01-20
4702	2	2026-09-01	2027-01-20
4703	1	2026-09-01	2027-01-20
4704	2	2026-09-01	2027-01-20
4705	1	2026-09-01	2027-01-20
4706	2	2026-09-01	2027-01-20
4707	1	2026-09-01	2027-01-20
4708	2	2026-09-01	2027-01-20
4709	1	2026-09-01	2027-01-20
4710	2	2026-09-01	2027-01-20
4711	1	2026-09-01	2027-01-20
4712	2	2026-09-01	2027-01-20
4713	1	2026-09-01	2027-01-20
4714	2	2026-09-01	2027-01-20
4715	1	2026-09-01	2027-01-20
4716	2	2026-09-01	2027-01-20
4717	1	2026-09-01	2027-01-20
4718	2	2026-09-01	2027-01-20
4719	1	2026-09-01	2027-01-20
4720	2	2026-09-01	2027-01-20
4721	1	2026-09-01	2027-01-20
4722	2	2026-09-01	2027-01-20
4723	1	2026-09-01	2027-01-20
4724	2	2026-09-01	2027-01-20
4725	1	2026-09-01	2027-01-20
4726	2	2026-09-01	2027-01-20
4727	1	2026-09-01	2027-01-20
4728	2	2026-09-01	2027-01-20
4729	1	2026-09-01	2027-01-20
4730	2	2026-09-01	2027-01-20
4731	1	2026-09-01	2027-01-20
4732	2	2026-09-01	2027-01-20
4733	1	2026-09-01	2027-01-20
4734	2	2026-09-01	2027-01-20
4735	1	2026-09-01	2027-01-20
4736	2	2026-09-01	2027-01-20
4737	1	2026-09-01	2027-01-20
4738	2	2026-09-01	2027-01-20
4739	1	2026-09-01	2027-01-20
4740	2	2026-09-01	2027-01-20
4741	1	2026-09-01	2027-01-20
4742	2	2026-09-01	2027-01-20
4743	1	2026-09-01	2027-01-20
4744	2	2026-09-01	2027-01-20
4745	1	2026-09-01	2027-01-20
4746	2	2026-09-01	2027-01-20
4747	1	2026-09-01	2027-01-20
4748	2	2026-09-01	2027-01-20
4749	1	2026-09-01	2027-01-20
4750	2	2026-09-01	2027-01-20
4751	1	2026-09-01	2027-01-20
4752	2	2026-09-01	2027-01-20
4753	1	2026-09-01	2027-01-20
4754	2	2026-09-01	2027-01-20
4755	1	2026-09-01	2027-01-20
4756	2	2026-09-01	2027-01-20
4757	1	2026-09-01	2027-01-20
4758	2	2026-09-01	2027-01-20
4759	1	2026-09-01	2027-01-20
4760	2	2026-09-01	2027-01-20
4761	1	2026-09-01	2027-01-20
4762	2	2026-09-01	2027-01-20
4763	1	2026-09-01	2027-01-20
4764	2	2026-09-01	2027-01-20
4765	1	2026-09-01	2027-01-20
4766	2	2026-09-01	2027-01-20
4767	1	2026-09-01	2027-01-20
4768	2	2026-09-01	2027-01-20
4769	1	2026-09-01	2027-01-20
4770	2	2026-09-01	2027-01-20
4771	1	2026-09-01	2027-01-20
4772	2	2026-09-01	2027-01-20
4773	1	2026-09-01	2027-01-20
4774	2	2026-09-01	2027-01-20
4775	1	2026-09-01	2027-01-20
4776	2	2026-09-01	2027-01-20
4777	1	2026-09-01	2027-01-20
4778	2	2026-09-01	2027-01-20
4779	1	2026-09-01	2027-01-20
4780	2	2026-09-01	2027-01-20
4781	1	2026-09-01	2027-01-20
4782	2	2026-09-01	2027-01-20
4783	1	2026-09-01	2027-01-20
4784	2	2026-09-01	2027-01-20
4785	1	2026-09-01	2027-01-20
4786	2	2026-09-01	2027-01-20
4787	1	2026-09-01	2027-01-20
4788	2	2026-09-01	2027-01-20
4789	1	2026-09-01	2027-01-20
4790	2	2026-09-01	2027-01-20
4791	1	2026-09-01	2027-01-20
4792	2	2026-09-01	2027-01-20
4793	1	2026-09-01	2027-01-20
4794	2	2026-09-01	2027-01-20
4795	1	2026-09-01	2027-01-20
4796	2	2026-09-01	2027-01-20
4797	1	2026-09-01	2027-01-20
4798	2	2026-09-01	2027-01-20
4799	1	2026-09-01	2027-01-20
4800	2	2026-09-01	2027-01-20
4801	1	2026-09-01	2027-01-20
4802	2	2026-09-01	2027-01-20
4803	1	2026-09-01	2027-01-20
4804	2	2026-09-01	2027-01-20
4805	1	2026-09-01	2027-01-20
4806	2	2026-09-01	2027-01-20
4807	1	2026-09-01	2027-01-20
4808	2	2026-09-01	2027-01-20
4809	1	2026-09-01	2027-01-20
4810	2	2026-09-01	2027-01-20
4811	1	2026-09-01	2027-01-20
4812	2	2026-09-01	2027-01-20
4813	1	2026-09-01	2027-01-20
4814	2	2026-09-01	2027-01-20
4815	1	2026-09-01	2027-01-20
4816	2	2026-09-01	2027-01-20
4817	1	2026-09-01	2027-01-20
4818	2	2026-09-01	2027-01-20
4819	1	2026-09-01	2027-01-20
4820	2	2026-09-01	2027-01-20
4821	1	2026-09-01	2027-01-20
4822	2	2026-09-01	2027-01-20
4823	1	2026-09-01	2027-01-20
4824	2	2026-09-01	2027-01-20
4825	1	2026-09-01	2027-01-20
4826	2	2026-09-01	2027-01-20
4827	1	2026-09-01	2027-01-20
4828	2	2026-09-01	2027-01-20
4829	1	2026-09-01	2027-01-20
4830	2	2026-09-01	2027-01-20
4831	1	2026-09-01	2027-01-20
4832	2	2026-09-01	2027-01-20
4833	1	2026-09-01	2027-01-20
4834	2	2026-09-01	2027-01-20
4835	1	2026-09-01	2027-01-20
4836	2	2026-09-01	2027-01-20
4837	1	2026-09-01	2027-01-20
4838	2	2026-09-01	2027-01-20
4839	1	2026-09-01	2027-01-20
4840	2	2026-09-01	2027-01-20
4841	1	2026-09-01	2027-01-20
4842	2	2026-09-01	2027-01-20
4843	1	2026-09-01	2027-01-20
4844	2	2026-09-01	2027-01-20
4845	1	2026-09-01	2027-01-20
4846	2	2026-09-01	2027-01-20
4847	1	2026-09-01	2027-01-20
4848	2	2026-09-01	2027-01-20
4849	1	2026-09-01	2027-01-20
4850	2	2026-09-01	2027-01-20
4851	1	2026-09-01	2027-01-20
4852	2	2026-09-01	2027-01-20
4853	1	2026-09-01	2027-01-20
4854	2	2026-09-01	2027-01-20
4855	1	2026-09-01	2027-01-20
4856	2	2026-09-01	2027-01-20
4857	1	2026-09-01	2027-01-20
4858	2	2026-09-01	2027-01-20
4859	1	2026-09-01	2027-01-20
4860	2	2026-09-01	2027-01-20
4861	1	2026-09-01	2027-01-20
4862	2	2026-09-01	2027-01-20
4863	1	2026-09-01	2027-01-20
4864	2	2026-09-01	2027-01-20
4865	1	2026-09-01	2027-01-20
4866	2	2026-09-01	2027-01-20
4867	1	2026-09-01	2027-01-20
4868	2	2026-09-01	2027-01-20
4869	1	2026-09-01	2027-01-20
4870	2	2026-09-01	2027-01-20
4871	1	2026-09-01	2027-01-20
4872	2	2026-09-01	2027-01-20
4873	1	2026-09-01	2027-01-20
4874	2	2026-09-01	2027-01-20
4875	1	2026-09-01	2027-01-20
4876	2	2026-09-01	2027-01-20
4877	1	2026-09-01	2027-01-20
4878	2	2026-09-01	2027-01-20
4879	1	2026-09-01	2027-01-20
4880	2	2026-09-01	2027-01-20
4881	1	2026-09-01	2027-01-20
4882	2	2026-09-01	2027-01-20
4883	1	2026-09-01	2027-01-20
4884	2	2026-09-01	2027-01-20
4885	1	2026-09-01	2027-01-20
4886	2	2026-09-01	2027-01-20
4887	1	2026-09-01	2027-01-20
4888	2	2026-09-01	2027-01-20
4889	1	2026-09-01	2027-01-20
4890	2	2026-09-01	2027-01-20
4891	1	2026-09-01	2027-01-20
4892	2	2026-09-01	2027-01-20
4893	1	2026-09-01	2027-01-20
4894	2	2026-09-01	2027-01-20
4895	1	2026-09-01	2027-01-20
4896	2	2026-09-01	2027-01-20
4897	1	2026-09-01	2027-01-20
4898	2	2026-09-01	2027-01-20
4899	1	2026-09-01	2027-01-20
4900	2	2026-09-01	2027-01-20
4901	1	2026-09-01	2027-01-20
4902	2	2026-09-01	2027-01-20
4903	1	2026-09-01	2027-01-20
4904	2	2026-09-01	2027-01-20
4905	1	2026-09-01	2027-01-20
4906	2	2026-09-01	2027-01-20
4907	1	2026-09-01	2027-01-20
4908	2	2026-09-01	2027-01-20
4909	1	2026-09-01	2027-01-20
4910	2	2026-09-01	2027-01-20
4911	1	2026-09-01	2027-01-20
4912	2	2026-09-01	2027-01-20
4913	1	2026-09-01	2027-01-20
4914	2	2026-09-01	2027-01-20
4915	1	2026-09-01	2027-01-20
4916	2	2026-09-01	2027-01-20
4917	1	2026-09-01	2027-01-20
4918	2	2026-09-01	2027-01-20
4919	1	2026-09-01	2027-01-20
4920	2	2026-09-01	2027-01-20
4921	1	2026-09-01	2027-01-20
4922	2	2026-09-01	2027-01-20
4923	1	2026-09-01	2027-01-20
4924	2	2026-09-01	2027-01-20
4925	1	2026-09-01	2027-01-20
4926	2	2026-09-01	2027-01-20
4927	1	2026-09-01	2027-01-20
4928	2	2026-09-01	2027-01-20
4929	1	2026-09-01	2027-01-20
4930	2	2026-09-01	2027-01-20
4931	1	2026-09-01	2027-01-20
4932	2	2026-09-01	2027-01-20
4933	1	2026-09-01	2027-01-20
4934	2	2026-09-01	2027-01-20
4935	1	2026-09-01	2027-01-20
4936	2	2026-09-01	2027-01-20
4937	1	2026-09-01	2027-01-20
4938	2	2026-09-01	2027-01-20
4939	1	2026-09-01	2027-01-20
4940	2	2026-09-01	2027-01-20
4941	1	2026-09-01	2027-01-20
4942	2	2026-09-01	2027-01-20
4943	1	2026-09-01	2027-01-20
4944	2	2026-09-01	2027-01-20
4945	1	2026-09-01	2027-01-20
4946	2	2026-09-01	2027-01-20
4947	1	2026-09-01	2027-01-20
4948	2	2026-09-01	2027-01-20
4949	1	2026-09-01	2027-01-20
4950	2	2026-09-01	2027-01-20
4951	1	2026-09-01	2027-01-20
4952	2	2026-09-01	2027-01-20
4953	1	2026-09-01	2027-01-20
4954	2	2026-09-01	2027-01-20
4955	1	2026-09-01	2027-01-20
4956	2	2026-09-01	2027-01-20
4957	1	2026-09-01	2027-01-20
4958	2	2026-09-01	2027-01-20
4959	1	2026-09-01	2027-01-20
4960	2	2026-09-01	2027-01-20
4961	1	2026-09-01	2027-01-20
4962	2	2026-09-01	2027-01-20
4963	1	2026-09-01	2027-01-20
4964	2	2026-09-01	2027-01-20
4965	1	2026-09-01	2027-01-20
4966	2	2026-09-01	2027-01-20
4967	1	2026-09-01	2027-01-20
4968	2	2026-09-01	2027-01-20
4969	1	2026-09-01	2027-01-20
4970	2	2026-09-01	2027-01-20
4971	1	2026-09-01	2027-01-20
4972	2	2026-09-01	2027-01-20
4973	1	2026-09-01	2027-01-20
4974	2	2026-09-01	2027-01-20
4975	1	2026-09-01	2027-01-20
4976	2	2026-09-01	2027-01-20
4977	1	2026-09-01	2027-01-20
4978	2	2026-09-01	2027-01-20
4979	1	2026-09-01	2027-01-20
4980	2	2026-09-01	2027-01-20
4981	1	2026-09-01	2027-01-20
4982	2	2026-09-01	2027-01-20
4983	1	2026-09-01	2027-01-20
4984	2	2026-09-01	2027-01-20
4985	1	2026-09-01	2027-01-20
4986	2	2026-09-01	2027-01-20
4987	1	2026-09-01	2027-01-20
4988	2	2026-09-01	2027-01-20
4989	1	2026-09-01	2027-01-20
4990	2	2026-09-01	2027-01-20
4991	1	2026-09-01	2027-01-20
4992	2	2026-09-01	2027-01-20
4993	1	2026-09-01	2027-01-20
4994	2	2026-09-01	2027-01-20
4995	1	2026-09-01	2027-01-20
4996	2	2026-09-01	2027-01-20
4997	1	2026-09-01	2027-01-20
4998	2	2026-09-01	2027-01-20
4999	1	2026-09-01	2027-01-20
5000	2	2026-09-01	2027-01-20
5001	1	2026-09-01	2027-01-20
5002	2	2026-09-01	2027-01-20
5003	1	2026-09-01	2027-01-20
5004	2	2026-09-01	2027-01-20
5005	1	2026-09-01	2027-01-20
5006	2	2026-09-01	2027-01-20
5007	1	2026-09-01	2027-01-20
5008	2	2026-09-01	2027-01-20
5009	1	2026-09-01	2027-01-20
5010	2	2026-09-01	2027-01-20
5011	1	2026-09-01	2027-01-20
5012	2	2026-09-01	2027-01-20
5013	1	2026-09-01	2027-01-20
5014	2	2026-09-01	2027-01-20
5015	1	2026-09-01	2027-01-20
5016	2	2026-09-01	2027-01-20
5017	1	2026-09-01	2027-01-20
5018	2	2026-09-01	2027-01-20
5019	1	2026-09-01	2027-01-20
5020	2	2026-09-01	2027-01-20
5021	1	2026-09-01	2027-01-20
5022	2	2026-09-01	2027-01-20
5023	1	2026-09-01	2027-01-20
5024	2	2026-09-01	2027-01-20
5025	1	2026-09-01	2027-01-20
5026	2	2026-09-01	2027-01-20
5027	1	2026-09-01	2027-01-20
5028	2	2026-09-01	2027-01-20
5029	1	2026-09-01	2027-01-20
5030	2	2026-09-01	2027-01-20
5031	1	2026-09-01	2027-01-20
5032	2	2026-09-01	2027-01-20
5033	1	2026-09-01	2027-01-20
5034	2	2026-09-01	2027-01-20
5035	1	2026-09-01	2027-01-20
5036	2	2026-09-01	2027-01-20
5037	1	2026-09-01	2027-01-20
5038	2	2026-09-01	2027-01-20
5039	1	2026-09-01	2027-01-20
5040	2	2026-09-01	2027-01-20
5041	1	2026-09-01	2027-01-20
5042	2	2026-09-01	2027-01-20
5043	1	2026-09-01	2027-01-20
5044	2	2026-09-01	2027-01-20
5045	1	2026-09-01	2027-01-20
5046	2	2026-09-01	2027-01-20
5047	1	2026-09-01	2027-01-20
5048	2	2026-09-01	2027-01-20
5049	1	2026-09-01	2027-01-20
5050	2	2026-09-01	2027-01-20
5051	1	2026-09-01	2027-01-20
5052	2	2026-09-01	2027-01-20
5053	1	2026-09-01	2027-01-20
5054	2	2026-09-01	2027-01-20
5055	1	2026-09-01	2027-01-20
5056	2	2026-09-01	2027-01-20
5057	1	2026-09-01	2027-01-20
5058	2	2026-09-01	2027-01-20
5059	1	2026-09-01	2027-01-20
5060	2	2026-09-01	2027-01-20
5061	1	2026-09-01	2027-01-20
5062	2	2026-09-01	2027-01-20
5063	1	2026-09-01	2027-01-20
5064	2	2026-09-01	2027-01-20
5065	1	2026-09-01	2027-01-20
5066	2	2026-09-01	2027-01-20
5067	1	2026-09-01	2027-01-20
5068	2	2026-09-01	2027-01-20
5069	1	2026-09-01	2027-01-20
5070	2	2026-09-01	2027-01-20
5071	1	2026-09-01	2027-01-20
5072	2	2026-09-01	2027-01-20
5073	1	2026-09-01	2027-01-20
5074	2	2026-09-01	2027-01-20
5075	1	2026-09-01	2027-01-20
5076	2	2026-09-01	2027-01-20
5077	1	2026-09-01	2027-01-20
5078	2	2026-09-01	2027-01-20
5079	1	2026-09-01	2027-01-20
5080	2	2026-09-01	2027-01-20
5081	1	2026-09-01	2027-01-20
5082	2	2026-09-01	2027-01-20
5083	1	2026-09-01	2027-01-20
5084	2	2026-09-01	2027-01-20
5085	1	2026-09-01	2027-01-20
5086	2	2026-09-01	2027-01-20
5087	1	2026-09-01	2027-01-20
5088	2	2026-09-01	2027-01-20
5089	1	2026-09-01	2027-01-20
5090	2	2026-09-01	2027-01-20
5091	1	2026-09-01	2027-01-20
5092	2	2026-09-01	2027-01-20
5093	1	2026-09-01	2027-01-20
5094	2	2026-09-01	2027-01-20
5095	1	2026-09-01	2027-01-20
5096	2	2026-09-01	2027-01-20
5097	1	2026-09-01	2027-01-20
5098	2	2026-09-01	2027-01-20
5099	1	2026-09-01	2027-01-20
5100	2	2026-09-01	2027-01-20
5101	1	2026-09-01	2027-01-20
5102	2	2026-09-01	2027-01-20
5103	1	2026-09-01	2027-01-20
5104	2	2026-09-01	2027-01-20
5105	1	2026-09-01	2027-01-20
5106	2	2026-09-01	2027-01-20
5107	1	2026-09-01	2027-01-20
5108	2	2026-09-01	2027-01-20
5109	1	2026-09-01	2027-01-20
5110	2	2026-09-01	2027-01-20
5111	1	2026-09-01	2027-01-20
5112	2	2026-09-01	2027-01-20
5113	1	2026-09-01	2027-01-20
5114	2	2026-09-01	2027-01-20
5115	1	2026-09-01	2027-01-20
5116	2	2026-09-01	2027-01-20
5117	1	2026-09-01	2027-01-20
5118	2	2026-09-01	2027-01-20
5119	1	2026-09-01	2027-01-20
5120	2	2026-09-01	2027-01-20
5121	1	2026-09-01	2027-01-20
5122	2	2026-09-01	2027-01-20
5123	1	2026-09-01	2027-01-20
5124	2	2026-09-01	2027-01-20
5125	1	2026-09-01	2027-01-20
5126	2	2026-09-01	2027-01-20
5127	1	2026-09-01	2027-01-20
5128	2	2026-09-01	2027-01-20
5129	1	2026-09-01	2027-01-20
5130	2	2026-09-01	2027-01-20
5131	1	2026-09-01	2027-01-20
5132	2	2026-09-01	2027-01-20
5133	1	2026-09-01	2027-01-20
5134	2	2026-09-01	2027-01-20
5135	1	2026-09-01	2027-01-20
5136	2	2026-09-01	2027-01-20
5137	1	2026-09-01	2027-01-20
5138	2	2026-09-01	2027-01-20
5139	1	2026-09-01	2027-01-20
5140	2	2026-09-01	2027-01-20
5141	1	2026-09-01	2027-01-20
5142	2	2026-09-01	2027-01-20
5143	1	2026-09-01	2027-01-20
5144	2	2026-09-01	2027-01-20
5145	1	2026-09-01	2027-01-20
5146	2	2026-09-01	2027-01-20
5147	1	2026-09-01	2027-01-20
5148	2	2026-09-01	2027-01-20
5149	1	2026-09-01	2027-01-20
5150	2	2026-09-01	2027-01-20
5151	1	2026-09-01	2027-01-20
5152	2	2026-09-01	2027-01-20
5153	1	2026-09-01	2027-01-20
5154	2	2026-09-01	2027-01-20
5155	1	2026-09-01	2027-01-20
5156	2	2026-09-01	2027-01-20
5157	1	2026-09-01	2027-01-20
5158	2	2026-09-01	2027-01-20
5159	1	2026-09-01	2027-01-20
5160	2	2026-09-01	2027-01-20
5161	1	2026-09-01	2027-01-20
5162	2	2026-09-01	2027-01-20
5163	1	2026-09-01	2027-01-20
5164	2	2026-09-01	2027-01-20
5165	1	2026-09-01	2027-01-20
5166	2	2026-09-01	2027-01-20
5167	1	2026-09-01	2027-01-20
5168	2	2026-09-01	2027-01-20
5169	1	2026-09-01	2027-01-20
5170	2	2026-09-01	2027-01-20
5171	1	2026-09-01	2027-01-20
5172	2	2026-09-01	2027-01-20
5173	1	2026-09-01	2027-01-20
5174	2	2026-09-01	2027-01-20
5175	1	2026-09-01	2027-01-20
5176	2	2026-09-01	2027-01-20
5177	1	2026-09-01	2027-01-20
5178	2	2026-09-01	2027-01-20
5179	1	2026-09-01	2027-01-20
5180	2	2026-09-01	2027-01-20
5181	1	2026-09-01	2027-01-20
5182	2	2026-09-01	2027-01-20
5183	1	2026-09-01	2027-01-20
5184	2	2026-09-01	2027-01-20
5185	1	2026-09-01	2027-01-20
5186	2	2026-09-01	2027-01-20
5187	1	2026-09-01	2027-01-20
5188	2	2026-09-01	2027-01-20
5189	1	2026-09-01	2027-01-20
5190	2	2026-09-01	2027-01-20
5191	1	2026-09-01	2027-01-20
5192	2	2026-09-01	2027-01-20
5193	1	2026-09-01	2027-01-20
5194	2	2026-09-01	2027-01-20
5195	1	2026-09-01	2027-01-20
5196	2	2026-09-01	2027-01-20
5197	1	2026-09-01	2027-01-20
5198	2	2026-09-01	2027-01-20
5199	1	2026-09-01	2027-01-20
5200	2	2026-09-01	2027-01-20
5201	1	2026-09-01	2027-01-20
5202	2	2026-09-01	2027-01-20
5203	1	2026-09-01	2027-01-20
5204	2	2026-09-01	2027-01-20
5205	1	2026-09-01	2027-01-20
5206	2	2026-09-01	2027-01-20
5207	1	2026-09-01	2027-01-20
5208	2	2026-09-01	2027-01-20
5209	1	2026-09-01	2027-01-20
5210	2	2026-09-01	2027-01-20
5211	1	2026-09-01	2027-01-20
5212	2	2026-09-01	2027-01-20
5213	1	2026-09-01	2027-01-20
5214	2	2026-09-01	2027-01-20
5215	1	2026-09-01	2027-01-20
5216	2	2026-09-01	2027-01-20
5217	1	2026-09-01	2027-01-20
5218	2	2026-09-01	2027-01-20
5219	1	2026-09-01	2027-01-20
5220	2	2026-09-01	2027-01-20
5221	1	2026-09-01	2027-01-20
5222	2	2026-09-01	2027-01-20
5223	1	2026-09-01	2027-01-20
5224	2	2026-09-01	2027-01-20
5225	1	2026-09-01	2027-01-20
5226	2	2026-09-01	2027-01-20
5227	1	2026-09-01	2027-01-20
5228	2	2026-09-01	2027-01-20
5229	1	2026-09-01	2027-01-20
5230	2	2026-09-01	2027-01-20
5231	1	2026-09-01	2027-01-20
5232	2	2026-09-01	2027-01-20
5233	1	2026-09-01	2027-01-20
5234	2	2026-09-01	2027-01-20
5235	1	2026-09-01	2027-01-20
5236	2	2026-09-01	2027-01-20
5237	1	2026-09-01	2027-01-20
5238	2	2026-09-01	2027-01-20
5239	1	2026-09-01	2027-01-20
5240	2	2026-09-01	2027-01-20
5241	1	2026-09-01	2027-01-20
5242	2	2026-09-01	2027-01-20
5243	1	2026-09-01	2027-01-20
5244	2	2026-09-01	2027-01-20
5245	1	2026-09-01	2027-01-20
5246	2	2026-09-01	2027-01-20
5247	1	2026-09-01	2027-01-20
5248	2	2026-09-01	2027-01-20
5249	1	2026-09-01	2027-01-20
5250	2	2026-09-01	2027-01-20
5251	1	2026-09-01	2027-01-20
5252	2	2026-09-01	2027-01-20
5253	1	2026-09-01	2027-01-20
5254	2	2026-09-01	2027-01-20
5255	1	2026-09-01	2027-01-20
5256	2	2026-09-01	2027-01-20
5257	1	2026-09-01	2027-01-20
5258	2	2026-09-01	2027-01-20
5259	1	2026-09-01	2027-01-20
5260	2	2026-09-01	2027-01-20
5261	1	2026-09-01	2027-01-20
5262	2	2026-09-01	2027-01-20
5263	1	2026-09-01	2027-01-20
5264	2	2026-09-01	2027-01-20
5265	1	2026-09-01	2027-01-20
5266	2	2026-09-01	2027-01-20
5267	1	2026-09-01	2027-01-20
5268	2	2026-09-01	2027-01-20
5269	1	2026-09-01	2027-01-20
5270	2	2026-09-01	2027-01-20
5271	1	2026-09-01	2027-01-20
5272	2	2026-09-01	2027-01-20
5273	1	2026-09-01	2027-01-20
5274	2	2026-09-01	2027-01-20
5275	1	2026-09-01	2027-01-20
5276	2	2026-09-01	2027-01-20
5277	1	2026-09-01	2027-01-20
5278	2	2026-09-01	2027-01-20
5279	1	2026-09-01	2027-01-20
5280	2	2026-09-01	2027-01-20
5281	1	2026-09-01	2027-01-20
5282	2	2026-09-01	2027-01-20
5283	1	2026-09-01	2027-01-20
5284	2	2026-09-01	2027-01-20
5285	1	2026-09-01	2027-01-20
5286	2	2026-09-01	2027-01-20
5287	1	2026-09-01	2027-01-20
5288	2	2026-09-01	2027-01-20
5289	1	2026-09-01	2027-01-20
5290	2	2026-09-01	2027-01-20
5291	1	2026-09-01	2027-01-20
5292	2	2026-09-01	2027-01-20
5293	1	2026-09-01	2027-01-20
5294	2	2026-09-01	2027-01-20
5295	1	2026-09-01	2027-01-20
5296	2	2026-09-01	2027-01-20
5297	1	2026-09-01	2027-01-20
5298	2	2026-09-01	2027-01-20
5299	1	2026-09-01	2027-01-20
5300	2	2026-09-01	2027-01-20
5301	1	2026-09-01	2027-01-20
5302	2	2026-09-01	2027-01-20
5303	1	2026-09-01	2027-01-20
5304	2	2026-09-01	2027-01-20
5305	1	2026-09-01	2027-01-20
5306	2	2026-09-01	2027-01-20
5307	1	2026-09-01	2027-01-20
5308	2	2026-09-01	2027-01-20
5309	1	2026-09-01	2027-01-20
5310	2	2026-09-01	2027-01-20
5311	1	2026-09-01	2027-01-20
5312	2	2026-09-01	2027-01-20
5313	1	2026-09-01	2027-01-20
5314	2	2026-09-01	2027-01-20
5315	1	2026-09-01	2027-01-20
5316	2	2026-09-01	2027-01-20
5317	1	2026-09-01	2027-01-20
5318	2	2026-09-01	2027-01-20
5319	1	2026-09-01	2027-01-20
5320	2	2026-09-01	2027-01-20
5321	1	2026-09-01	2027-01-20
5322	2	2026-09-01	2027-01-20
5323	1	2026-09-01	2027-01-20
5324	2	2026-09-01	2027-01-20
5325	1	2026-09-01	2027-01-20
5326	2	2026-09-01	2027-01-20
5327	1	2026-09-01	2027-01-20
5328	2	2026-09-01	2027-01-20
5329	1	2026-09-01	2027-01-20
5330	2	2026-09-01	2027-01-20
5331	1	2026-09-01	2027-01-20
5332	2	2026-09-01	2027-01-20
5333	1	2026-09-01	2027-01-20
5334	2	2026-09-01	2027-01-20
5335	1	2026-09-01	2027-01-20
5336	2	2026-09-01	2027-01-20
5337	1	2026-09-01	2027-01-20
5338	2	2026-09-01	2027-01-20
5339	1	2026-09-01	2027-01-20
5340	2	2026-09-01	2027-01-20
5341	1	2026-09-01	2027-01-20
5342	2	2026-09-01	2027-01-20
5343	1	2026-09-01	2027-01-20
5344	2	2026-09-01	2027-01-20
5345	1	2026-09-01	2027-01-20
5346	2	2026-09-01	2027-01-20
5347	1	2026-09-01	2027-01-20
5348	2	2026-09-01	2027-01-20
5349	1	2026-09-01	2027-01-20
5350	2	2026-09-01	2027-01-20
5351	1	2026-09-01	2027-01-20
5352	2	2026-09-01	2027-01-20
5353	1	2026-09-01	2027-01-20
5354	2	2026-09-01	2027-01-20
5355	1	2026-09-01	2027-01-20
5356	2	2026-09-01	2027-01-20
5357	1	2026-09-01	2027-01-20
5358	2	2026-09-01	2027-01-20
5359	1	2026-09-01	2027-01-20
5360	2	2026-09-01	2027-01-20
5361	1	2026-09-01	2027-01-20
5362	2	2026-09-01	2027-01-20
5363	1	2026-09-01	2027-01-20
5364	2	2026-09-01	2027-01-20
5365	1	2026-09-01	2027-01-20
5366	2	2026-09-01	2027-01-20
5367	1	2026-09-01	2027-01-20
5368	2	2026-09-01	2027-01-20
5369	1	2026-09-01	2027-01-20
5370	2	2026-09-01	2027-01-20
5371	1	2026-09-01	2027-01-20
5372	2	2026-09-01	2027-01-20
5373	1	2026-09-01	2027-01-20
5374	2	2026-09-01	2027-01-20
5375	1	2026-09-01	2027-01-20
5376	2	2026-09-01	2027-01-20
5377	1	2026-09-01	2027-01-20
5378	2	2026-09-01	2027-01-20
5379	1	2026-09-01	2027-01-20
5380	2	2026-09-01	2027-01-20
5381	1	2026-09-01	2027-01-20
5382	2	2026-09-01	2027-01-20
5383	1	2026-09-01	2027-01-20
5384	2	2026-09-01	2027-01-20
5385	1	2026-09-01	2027-01-20
5386	2	2026-09-01	2027-01-20
5387	1	2026-09-01	2027-01-20
5388	2	2026-09-01	2027-01-20
5389	1	2026-09-01	2027-01-20
5390	2	2026-09-01	2027-01-20
5391	1	2026-09-01	2027-01-20
5392	2	2026-09-01	2027-01-20
5393	1	2026-09-01	2027-01-20
5394	2	2026-09-01	2027-01-20
5395	1	2026-09-01	2027-01-20
5396	2	2026-09-01	2027-01-20
5397	1	2026-09-01	2027-01-20
5398	2	2026-09-01	2027-01-20
5399	1	2026-09-01	2027-01-20
5400	2	2026-09-01	2027-01-20
5401	1	2026-09-01	2027-01-20
5402	2	2026-09-01	2027-01-20
5403	1	2026-09-01	2027-01-20
5404	2	2026-09-01	2027-01-20
5405	1	2026-09-01	2027-01-20
5406	2	2026-09-01	2027-01-20
5407	1	2026-09-01	2027-01-20
5408	2	2026-09-01	2027-01-20
5409	1	2026-09-01	2027-01-20
5410	2	2026-09-01	2027-01-20
5411	1	2026-09-01	2027-01-20
5412	2	2026-09-01	2027-01-20
5413	1	2026-09-01	2027-01-20
5414	2	2026-09-01	2027-01-20
5415	1	2026-09-01	2027-01-20
5416	2	2026-09-01	2027-01-20
5417	1	2026-09-01	2027-01-20
5418	2	2026-09-01	2027-01-20
5419	1	2026-09-01	2027-01-20
5420	2	2026-09-01	2027-01-20
5421	1	2026-09-01	2027-01-20
5422	2	2026-09-01	2027-01-20
5423	1	2026-09-01	2027-01-20
5424	2	2026-09-01	2027-01-20
5425	1	2026-09-01	2027-01-20
5426	2	2026-09-01	2027-01-20
5427	1	2026-09-01	2027-01-20
5428	2	2026-09-01	2027-01-20
5429	1	2026-09-01	2027-01-20
5430	2	2026-09-01	2027-01-20
5431	1	2026-09-01	2027-01-20
5432	2	2026-09-01	2027-01-20
5433	1	2026-09-01	2027-01-20
5434	2	2026-09-01	2027-01-20
5435	1	2026-09-01	2027-01-20
5436	2	2026-09-01	2027-01-20
5437	1	2026-09-01	2027-01-20
5438	2	2026-09-01	2027-01-20
5439	1	2026-09-01	2027-01-20
5440	2	2026-09-01	2027-01-20
5441	1	2026-09-01	2027-01-20
5442	2	2026-09-01	2027-01-20
5443	1	2026-09-01	2027-01-20
5444	2	2026-09-01	2027-01-20
5445	1	2026-09-01	2027-01-20
5446	2	2026-09-01	2027-01-20
5447	1	2026-09-01	2027-01-20
5448	2	2026-09-01	2027-01-20
5449	1	2026-09-01	2027-01-20
5450	2	2026-09-01	2027-01-20
5451	1	2026-09-01	2027-01-20
5452	2	2026-09-01	2027-01-20
5453	1	2026-09-01	2027-01-20
5454	2	2026-09-01	2027-01-20
5455	1	2026-09-01	2027-01-20
5456	2	2026-09-01	2027-01-20
5457	1	2026-09-01	2027-01-20
5458	2	2026-09-01	2027-01-20
5459	1	2026-09-01	2027-01-20
5460	2	2026-09-01	2027-01-20
5461	1	2026-09-01	2027-01-20
5462	2	2026-09-01	2027-01-20
5463	1	2026-09-01	2027-01-20
5464	2	2026-09-01	2027-01-20
5465	1	2026-09-01	2027-01-20
5466	2	2026-09-01	2027-01-20
5467	1	2026-09-01	2027-01-20
5468	2	2026-09-01	2027-01-20
5469	1	2026-09-01	2027-01-20
5470	2	2026-09-01	2027-01-20
5471	1	2026-09-01	2027-01-20
5472	2	2026-09-01	2027-01-20
5473	1	2026-09-01	2027-01-20
5474	2	2026-09-01	2027-01-20
5475	1	2026-09-01	2027-01-20
5476	2	2026-09-01	2027-01-20
5477	1	2026-09-01	2027-01-20
5478	2	2026-09-01	2027-01-20
5479	1	2026-09-01	2027-01-20
5480	2	2026-09-01	2027-01-20
5481	1	2026-09-01	2027-01-20
5482	2	2026-09-01	2027-01-20
5483	1	2026-09-01	2027-01-20
5484	2	2026-09-01	2027-01-20
5485	1	2026-09-01	2027-01-20
5486	2	2026-09-01	2027-01-20
5487	1	2026-09-01	2027-01-20
5488	2	2026-09-01	2027-01-20
5489	1	2026-09-01	2027-01-20
5490	2	2026-09-01	2027-01-20
5491	1	2026-09-01	2027-01-20
5492	2	2026-09-01	2027-01-20
5493	1	2026-09-01	2027-01-20
5494	2	2026-09-01	2027-01-20
5495	1	2026-09-01	2027-01-20
5496	2	2026-09-01	2027-01-20
5497	1	2026-09-01	2027-01-20
5498	2	2026-09-01	2027-01-20
5499	1	2026-09-01	2027-01-20
5500	2	2026-09-01	2027-01-20
5501	1	2026-09-01	2027-01-20
5502	2	2026-09-01	2027-01-20
5503	1	2026-09-01	2027-01-20
5504	2	2026-09-01	2027-01-20
5505	1	2026-09-01	2027-01-20
5506	2	2026-09-01	2027-01-20
5507	1	2026-09-01	2027-01-20
5508	2	2026-09-01	2027-01-20
5509	1	2026-09-01	2027-01-20
5510	2	2026-09-01	2027-01-20
5511	1	2026-09-01	2027-01-20
5512	2	2026-09-01	2027-01-20
5513	1	2026-09-01	2027-01-20
5514	2	2026-09-01	2027-01-20
5515	1	2026-09-01	2027-01-20
5516	2	2026-09-01	2027-01-20
5517	1	2026-09-01	2027-01-20
5518	2	2026-09-01	2027-01-20
5519	1	2026-09-01	2027-01-20
5520	2	2026-09-01	2027-01-20
5521	1	2026-09-01	2027-01-20
5522	2	2026-09-01	2027-01-20
5523	1	2026-09-01	2027-01-20
5524	2	2026-09-01	2027-01-20
5525	1	2026-09-01	2027-01-20
5526	2	2026-09-01	2027-01-20
5527	1	2026-09-01	2027-01-20
5528	2	2026-09-01	2027-01-20
5529	1	2026-09-01	2027-01-20
5530	2	2026-09-01	2027-01-20
5531	1	2026-09-01	2027-01-20
5532	2	2026-09-01	2027-01-20
5533	1	2026-09-01	2027-01-20
5534	2	2026-09-01	2027-01-20
5535	1	2026-09-01	2027-01-20
5536	2	2026-09-01	2027-01-20
5537	1	2026-09-01	2027-01-20
5538	2	2026-09-01	2027-01-20
5539	1	2026-09-01	2027-01-20
5540	2	2026-09-01	2027-01-20
5541	1	2026-09-01	2027-01-20
5542	2	2026-09-01	2027-01-20
5543	1	2026-09-01	2027-01-20
5544	2	2026-09-01	2027-01-20
5545	1	2026-09-01	2027-01-20
5546	2	2026-09-01	2027-01-20
5547	1	2026-09-01	2027-01-20
5548	2	2026-09-01	2027-01-20
5549	1	2026-09-01	2027-01-20
5550	2	2026-09-01	2027-01-20
5551	1	2026-09-01	2027-01-20
5552	2	2026-09-01	2027-01-20
5553	1	2026-09-01	2027-01-20
5554	2	2026-09-01	2027-01-20
5555	1	2026-09-01	2027-01-20
5556	2	2026-09-01	2027-01-20
5557	1	2026-09-01	2027-01-20
5558	2	2026-09-01	2027-01-20
5559	1	2026-09-01	2027-01-20
5560	2	2026-09-01	2027-01-20
5561	1	2026-09-01	2027-01-20
5562	2	2026-09-01	2027-01-20
5563	1	2026-09-01	2027-01-20
5564	2	2026-09-01	2027-01-20
5565	1	2026-09-01	2027-01-20
5566	2	2026-09-01	2027-01-20
5567	1	2026-09-01	2027-01-20
5568	2	2026-09-01	2027-01-20
5569	1	2026-09-01	2027-01-20
5570	2	2026-09-01	2027-01-20
5571	1	2026-09-01	2027-01-20
5572	2	2026-09-01	2027-01-20
5573	1	2026-09-01	2027-01-20
5574	2	2026-09-01	2027-01-20
5575	1	2026-09-01	2027-01-20
5576	2	2026-09-01	2027-01-20
5577	1	2026-09-01	2027-01-20
5578	2	2026-09-01	2027-01-20
5579	1	2026-09-01	2027-01-20
5580	2	2026-09-01	2027-01-20
5581	1	2026-09-01	2027-01-20
5582	2	2026-09-01	2027-01-20
5583	1	2026-09-01	2027-01-20
5584	2	2026-09-01	2027-01-20
5585	1	2026-09-01	2027-01-20
5586	2	2026-09-01	2027-01-20
5587	1	2026-09-01	2027-01-20
5588	2	2026-09-01	2027-01-20
5589	1	2026-09-01	2027-01-20
5590	2	2026-09-01	2027-01-20
5591	1	2026-09-01	2027-01-20
5592	2	2026-09-01	2027-01-20
5593	1	2026-09-01	2027-01-20
5594	2	2026-09-01	2027-01-20
5595	1	2026-09-01	2027-01-20
5596	2	2026-09-01	2027-01-20
5597	1	2026-09-01	2027-01-20
5598	2	2026-09-01	2027-01-20
5599	1	2026-09-01	2027-01-20
5600	2	2026-09-01	2027-01-20
5601	1	2026-09-01	2027-01-20
5602	2	2026-09-01	2027-01-20
5603	1	2026-09-01	2027-01-20
5604	2	2026-09-01	2027-01-20
5605	1	2026-09-01	2027-01-20
5606	2	2026-09-01	2027-01-20
5607	1	2026-09-01	2027-01-20
5608	2	2026-09-01	2027-01-20
5609	1	2026-09-01	2027-01-20
5610	2	2026-09-01	2027-01-20
5611	1	2026-09-01	2027-01-20
5612	2	2026-09-01	2027-01-20
5613	1	2026-09-01	2027-01-20
5614	2	2026-09-01	2027-01-20
5615	1	2026-09-01	2027-01-20
5616	2	2026-09-01	2027-01-20
5617	1	2026-09-01	2027-01-20
5618	2	2026-09-01	2027-01-20
5619	1	2026-09-01	2027-01-20
5620	2	2026-09-01	2027-01-20
5621	1	2026-09-01	2027-01-20
5622	2	2026-09-01	2027-01-20
5623	1	2026-09-01	2027-01-20
5624	2	2026-09-01	2027-01-20
5625	1	2026-09-01	2027-01-20
5626	2	2026-09-01	2027-01-20
5627	1	2026-09-01	2027-01-20
5628	2	2026-09-01	2027-01-20
5629	1	2026-09-01	2027-01-20
5630	2	2026-09-01	2027-01-20
5631	1	2026-09-01	2027-01-20
5632	2	2026-09-01	2027-01-20
5633	1	2026-09-01	2027-01-20
5634	2	2026-09-01	2027-01-20
5635	1	2026-09-01	2027-01-20
5636	2	2026-09-01	2027-01-20
5637	1	2026-09-01	2027-01-20
5638	2	2026-09-01	2027-01-20
5639	1	2026-09-01	2027-01-20
5640	2	2026-09-01	2027-01-20
5641	1	2026-09-01	2027-01-20
5642	2	2026-09-01	2027-01-20
5643	1	2026-09-01	2027-01-20
5644	2	2026-09-01	2027-01-20
5645	1	2026-09-01	2027-01-20
5646	2	2026-09-01	2027-01-20
5647	1	2026-09-01	2027-01-20
5648	2	2026-09-01	2027-01-20
5649	1	2026-09-01	2027-01-20
5650	2	2026-09-01	2027-01-20
5651	1	2026-09-01	2027-01-20
5652	2	2026-09-01	2027-01-20
5653	1	2026-09-01	2027-01-20
5654	2	2026-09-01	2027-01-20
5655	1	2026-09-01	2027-01-20
5656	2	2026-09-01	2027-01-20
5657	1	2026-09-01	2027-01-20
5658	2	2026-09-01	2027-01-20
5659	1	2026-09-01	2027-01-20
5660	2	2026-09-01	2027-01-20
5661	1	2026-09-01	2027-01-20
5662	2	2026-09-01	2027-01-20
5663	1	2026-09-01	2027-01-20
5664	2	2026-09-01	2027-01-20
5665	1	2026-09-01	2027-01-20
5666	2	2026-09-01	2027-01-20
5667	1	2026-09-01	2027-01-20
5668	2	2026-09-01	2027-01-20
5669	1	2026-09-01	2027-01-20
5670	2	2026-09-01	2027-01-20
5671	1	2026-09-01	2027-01-20
5672	2	2026-09-01	2027-01-20
5673	1	2026-09-01	2027-01-20
5674	2	2026-09-01	2027-01-20
5675	1	2026-09-01	2027-01-20
5676	2	2026-09-01	2027-01-20
5677	1	2026-09-01	2027-01-20
5678	2	2026-09-01	2027-01-20
5679	1	2026-09-01	2027-01-20
5680	2	2026-09-01	2027-01-20
5681	1	2026-09-01	2027-01-20
5682	2	2026-09-01	2027-01-20
5683	1	2026-09-01	2027-01-20
5684	2	2026-09-01	2027-01-20
5685	1	2026-09-01	2027-01-20
5686	2	2026-09-01	2027-01-20
5687	1	2026-09-01	2027-01-20
5688	2	2026-09-01	2027-01-20
5689	1	2026-09-01	2027-01-20
5690	2	2026-09-01	2027-01-20
5691	1	2026-09-01	2027-01-20
5692	2	2026-09-01	2027-01-20
5693	1	2026-09-01	2027-01-20
5694	2	2026-09-01	2027-01-20
5695	1	2026-09-01	2027-01-20
5696	2	2026-09-01	2027-01-20
5697	1	2026-09-01	2027-01-20
5698	2	2026-09-01	2027-01-20
5699	1	2026-09-01	2027-01-20
5700	2	2026-09-01	2027-01-20
5701	1	2026-09-01	2027-01-20
5702	2	2026-09-01	2027-01-20
5703	1	2026-09-01	2027-01-20
5704	2	2026-09-01	2027-01-20
5705	1	2026-09-01	2027-01-20
5706	2	2026-09-01	2027-01-20
5707	1	2026-09-01	2027-01-20
5708	2	2026-09-01	2027-01-20
5709	1	2026-09-01	2027-01-20
5710	2	2026-09-01	2027-01-20
5711	1	2026-09-01	2027-01-20
5712	2	2026-09-01	2027-01-20
5713	1	2026-09-01	2027-01-20
5714	2	2026-09-01	2027-01-20
5715	1	2026-09-01	2027-01-20
5716	2	2026-09-01	2027-01-20
5717	1	2026-09-01	2027-01-20
5718	2	2026-09-01	2027-01-20
5719	1	2026-09-01	2027-01-20
5720	2	2026-09-01	2027-01-20
5721	1	2026-09-01	2027-01-20
5722	2	2026-09-01	2027-01-20
5723	1	2026-09-01	2027-01-20
5724	2	2026-09-01	2027-01-20
5725	1	2026-09-01	2027-01-20
5726	2	2026-09-01	2027-01-20
5727	1	2026-09-01	2027-01-20
5728	2	2026-09-01	2027-01-20
5729	1	2026-09-01	2027-01-20
5730	2	2026-09-01	2027-01-20
5731	1	2026-09-01	2027-01-20
5732	2	2026-09-01	2027-01-20
5733	1	2026-09-01	2027-01-20
5734	2	2026-09-01	2027-01-20
5735	1	2026-09-01	2027-01-20
5736	2	2026-09-01	2027-01-20
5737	1	2026-09-01	2027-01-20
5738	2	2026-09-01	2027-01-20
5739	1	2026-09-01	2027-01-20
5740	2	2026-09-01	2027-01-20
5741	1	2026-09-01	2027-01-20
5742	2	2026-09-01	2027-01-20
5743	1	2026-09-01	2027-01-20
5744	2	2026-09-01	2027-01-20
5745	1	2026-09-01	2027-01-20
5746	2	2026-09-01	2027-01-20
5747	1	2026-09-01	2027-01-20
5748	2	2026-09-01	2027-01-20
5749	1	2026-09-01	2027-01-20
5750	2	2026-09-01	2027-01-20
5751	1	2026-09-01	2027-01-20
5752	2	2026-09-01	2027-01-20
5753	1	2026-09-01	2027-01-20
5754	2	2026-09-01	2027-01-20
5755	1	2026-09-01	2027-01-20
5756	2	2026-09-01	2027-01-20
5757	1	2026-09-01	2027-01-20
5758	2	2026-09-01	2027-01-20
5759	1	2026-09-01	2027-01-20
5760	2	2026-09-01	2027-01-20
5761	1	2026-09-01	2027-01-20
5762	2	2026-09-01	2027-01-20
5763	1	2026-09-01	2027-01-20
5764	2	2026-09-01	2027-01-20
5765	1	2026-09-01	2027-01-20
5766	2	2026-09-01	2027-01-20
5767	1	2026-09-01	2027-01-20
5768	2	2026-09-01	2027-01-20
5769	1	2026-09-01	2027-01-20
5770	2	2026-09-01	2027-01-20
5771	1	2026-09-01	2027-01-20
5772	2	2026-09-01	2027-01-20
5773	1	2026-09-01	2027-01-20
5774	2	2026-09-01	2027-01-20
5775	1	2026-09-01	2027-01-20
5776	2	2026-09-01	2027-01-20
5777	1	2026-09-01	2027-01-20
5778	2	2026-09-01	2027-01-20
5779	1	2026-09-01	2027-01-20
5780	2	2026-09-01	2027-01-20
5781	1	2026-09-01	2027-01-20
5782	2	2026-09-01	2027-01-20
5783	1	2026-09-01	2027-01-20
5784	2	2026-09-01	2027-01-20
5785	1	2026-09-01	2027-01-20
5786	2	2026-09-01	2027-01-20
5787	1	2026-09-01	2027-01-20
5788	2	2026-09-01	2027-01-20
5789	1	2026-09-01	2027-01-20
5790	2	2026-09-01	2027-01-20
5791	1	2026-09-01	2027-01-20
5792	2	2026-09-01	2027-01-20
5793	1	2026-09-01	2027-01-20
5794	2	2026-09-01	2027-01-20
5795	1	2026-09-01	2027-01-20
5796	2	2026-09-01	2027-01-20
5797	1	2026-09-01	2027-01-20
5798	2	2026-09-01	2027-01-20
5799	1	2026-09-01	2027-01-20
5800	2	2026-09-01	2027-01-20
5801	1	2026-09-01	2027-01-20
5802	2	2026-09-01	2027-01-20
5803	1	2026-09-01	2027-01-20
5804	2	2026-09-01	2027-01-20
5805	1	2026-09-01	2027-01-20
5806	2	2026-09-01	2027-01-20
5807	1	2026-09-01	2027-01-20
5808	2	2026-09-01	2027-01-20
5809	1	2026-09-01	2027-01-20
5810	2	2026-09-01	2027-01-20
5811	1	2026-09-01	2027-01-20
5812	2	2026-09-01	2027-01-20
5813	1	2026-09-01	2027-01-20
5814	2	2026-09-01	2027-01-20
5815	1	2026-09-01	2027-01-20
5816	2	2026-09-01	2027-01-20
5817	1	2026-09-01	2027-01-20
5818	2	2026-09-01	2027-01-20
5819	1	2026-09-01	2027-01-20
5820	2	2026-09-01	2027-01-20
5821	1	2026-09-01	2027-01-20
5822	2	2026-09-01	2027-01-20
5823	1	2026-09-01	2027-01-20
5824	2	2026-09-01	2027-01-20
5825	1	2026-09-01	2027-01-20
5826	2	2026-09-01	2027-01-20
5827	1	2026-09-01	2027-01-20
5828	2	2026-09-01	2027-01-20
5829	1	2026-09-01	2027-01-20
5830	2	2026-09-01	2027-01-20
5831	1	2026-09-01	2027-01-20
5832	2	2026-09-01	2027-01-20
5833	1	2026-09-01	2027-01-20
5834	2	2026-09-01	2027-01-20
5835	1	2026-09-01	2027-01-20
5836	2	2026-09-01	2027-01-20
5837	1	2026-09-01	2027-01-20
5838	2	2026-09-01	2027-01-20
5839	1	2026-09-01	2027-01-20
5840	2	2026-09-01	2027-01-20
5841	1	2026-09-01	2027-01-20
5842	2	2026-09-01	2027-01-20
5843	1	2026-09-01	2027-01-20
5844	2	2026-09-01	2027-01-20
5845	1	2026-09-01	2027-01-20
5846	2	2026-09-01	2027-01-20
5847	1	2026-09-01	2027-01-20
5848	2	2026-09-01	2027-01-20
5849	1	2026-09-01	2027-01-20
5850	2	2026-09-01	2027-01-20
5851	1	2026-09-01	2027-01-20
5852	2	2026-09-01	2027-01-20
5853	1	2026-09-01	2027-01-20
5854	2	2026-09-01	2027-01-20
5855	1	2026-09-01	2027-01-20
5856	2	2026-09-01	2027-01-20
5857	1	2026-09-01	2027-01-20
5858	2	2026-09-01	2027-01-20
5859	1	2026-09-01	2027-01-20
5860	2	2026-09-01	2027-01-20
5861	1	2026-09-01	2027-01-20
5862	2	2026-09-01	2027-01-20
5863	1	2026-09-01	2027-01-20
5864	2	2026-09-01	2027-01-20
5865	1	2026-09-01	2027-01-20
5866	2	2026-09-01	2027-01-20
5867	1	2026-09-01	2027-01-20
5868	2	2026-09-01	2027-01-20
5869	1	2026-09-01	2027-01-20
5870	2	2026-09-01	2027-01-20
5871	1	2026-09-01	2027-01-20
5872	2	2026-09-01	2027-01-20
5873	1	2026-09-01	2027-01-20
5874	2	2026-09-01	2027-01-20
5875	1	2026-09-01	2027-01-20
5876	2	2026-09-01	2027-01-20
5877	1	2026-09-01	2027-01-20
5878	2	2026-09-01	2027-01-20
5879	1	2026-09-01	2027-01-20
5880	2	2026-09-01	2027-01-20
5881	1	2026-09-01	2027-01-20
5882	2	2026-09-01	2027-01-20
5883	1	2026-09-01	2027-01-20
5884	2	2026-09-01	2027-01-20
5885	1	2026-09-01	2027-01-20
5886	2	2026-09-01	2027-01-20
5887	1	2026-09-01	2027-01-20
5888	2	2026-09-01	2027-01-20
5889	1	2026-09-01	2027-01-20
5890	2	2026-09-01	2027-01-20
5891	1	2026-09-01	2027-01-20
5892	2	2026-09-01	2027-01-20
5893	1	2026-09-01	2027-01-20
5894	2	2026-09-01	2027-01-20
5895	1	2026-09-01	2027-01-20
5896	2	2026-09-01	2027-01-20
5897	1	2026-09-01	2027-01-20
5898	2	2026-09-01	2027-01-20
5899	1	2026-09-01	2027-01-20
5900	2	2026-09-01	2027-01-20
5901	1	2026-09-01	2027-01-20
5902	2	2026-09-01	2027-01-20
5903	1	2026-09-01	2027-01-20
5904	2	2026-09-01	2027-01-20
5905	1	2026-09-01	2027-01-20
5906	2	2026-09-01	2027-01-20
5907	1	2026-09-01	2027-01-20
5908	2	2026-09-01	2027-01-20
5909	1	2026-09-01	2027-01-20
5910	2	2026-09-01	2027-01-20
5911	1	2026-09-01	2027-01-20
5912	2	2026-09-01	2027-01-20
5913	1	2026-09-01	2027-01-20
5914	2	2026-09-01	2027-01-20
5915	1	2026-09-01	2027-01-20
5916	2	2026-09-01	2027-01-20
5917	1	2026-09-01	2027-01-20
5918	2	2026-09-01	2027-01-20
5919	1	2026-09-01	2027-01-20
5920	2	2026-09-01	2027-01-20
5921	1	2026-09-01	2027-01-20
5922	2	2026-09-01	2027-01-20
5923	1	2026-09-01	2027-01-20
5924	2	2026-09-01	2027-01-20
5925	1	2026-09-01	2027-01-20
5926	2	2026-09-01	2027-01-20
5927	1	2026-09-01	2027-01-20
5928	2	2026-09-01	2027-01-20
5929	1	2026-09-01	2027-01-20
5930	2	2026-09-01	2027-01-20
5931	1	2026-09-01	2027-01-20
5932	2	2026-09-01	2027-01-20
5933	1	2026-09-01	2027-01-20
5934	2	2026-09-01	2027-01-20
5935	1	2026-09-01	2027-01-20
5936	2	2026-09-01	2027-01-20
5937	1	2026-09-01	2027-01-20
5938	2	2026-09-01	2027-01-20
5939	1	2026-09-01	2027-01-20
5940	2	2026-09-01	2027-01-20
5941	1	2026-09-01	2027-01-20
5942	2	2026-09-01	2027-01-20
5943	1	2026-09-01	2027-01-20
5944	2	2026-09-01	2027-01-20
5945	1	2026-09-01	2027-01-20
5946	2	2026-09-01	2027-01-20
5947	1	2026-09-01	2027-01-20
5948	2	2026-09-01	2027-01-20
5949	1	2026-09-01	2027-01-20
5950	2	2026-09-01	2027-01-20
5951	1	2026-09-01	2027-01-20
5952	2	2026-09-01	2027-01-20
5953	1	2026-09-01	2027-01-20
5954	2	2026-09-01	2027-01-20
5955	1	2026-09-01	2027-01-20
5956	2	2026-09-01	2027-01-20
5957	1	2026-09-01	2027-01-20
5958	2	2026-09-01	2027-01-20
5959	1	2026-09-01	2027-01-20
5960	2	2026-09-01	2027-01-20
5961	1	2026-09-01	2027-01-20
5962	2	2026-09-01	2027-01-20
5963	1	2026-09-01	2027-01-20
5964	2	2026-09-01	2027-01-20
5965	1	2026-09-01	2027-01-20
5966	2	2026-09-01	2027-01-20
5967	1	2026-09-01	2027-01-20
5968	2	2026-09-01	2027-01-20
5969	1	2026-09-01	2027-01-20
5970	2	2026-09-01	2027-01-20
5971	1	2026-09-01	2027-01-20
5972	2	2026-09-01	2027-01-20
5973	1	2026-09-01	2027-01-20
5974	2	2026-09-01	2027-01-20
5975	1	2026-09-01	2027-01-20
5976	2	2026-09-01	2027-01-20
5977	1	2026-09-01	2027-01-20
5978	2	2026-09-01	2027-01-20
5979	1	2026-09-01	2027-01-20
5980	2	2026-09-01	2027-01-20
5981	1	2026-09-01	2027-01-20
5982	2	2026-09-01	2027-01-20
5983	1	2026-09-01	2027-01-20
5984	2	2026-09-01	2027-01-20
5985	1	2026-09-01	2027-01-20
5986	2	2026-09-01	2027-01-20
5987	1	2026-09-01	2027-01-20
5988	2	2026-09-01	2027-01-20
5989	1	2026-09-01	2027-01-20
5990	2	2026-09-01	2027-01-20
5991	1	2026-09-01	2027-01-20
5992	2	2026-09-01	2027-01-20
5993	1	2026-09-01	2027-01-20
5994	2	2026-09-01	2027-01-20
5995	1	2026-09-01	2027-01-20
5996	2	2026-09-01	2027-01-20
5997	1	2026-09-01	2027-01-20
5998	2	2026-09-01	2027-01-20
5999	1	2026-09-01	2027-01-20
6000	2	2026-09-01	2027-01-20
6001	1	2026-09-01	2027-01-20
6002	2	2026-09-01	2027-01-20
6003	1	2026-09-01	2027-01-20
6004	2	2026-09-01	2027-01-20
6005	1	2026-09-01	2027-01-20
6006	2	2026-09-01	2027-01-20
6007	1	2026-09-01	2027-01-20
6008	2	2026-09-01	2027-01-20
6009	1	2026-09-01	2027-01-20
6010	2	2026-09-01	2027-01-20
6011	1	2026-09-01	2027-01-20
6012	2	2026-09-01	2027-01-20
6013	1	2026-09-01	2027-01-20
6014	2	2026-09-01	2027-01-20
6015	1	2026-09-01	2027-01-20
6016	2	2026-09-01	2027-01-20
6017	1	2026-09-01	2027-01-20
6018	2	2026-09-01	2027-01-20
6019	1	2026-09-01	2027-01-20
6020	2	2026-09-01	2027-01-20
6021	1	2026-09-01	2027-01-20
6022	2	2026-09-01	2027-01-20
6023	1	2026-09-01	2027-01-20
6024	2	2026-09-01	2027-01-20
6025	1	2026-09-01	2027-01-20
6026	2	2026-09-01	2027-01-20
6027	1	2026-09-01	2027-01-20
6028	2	2026-09-01	2027-01-20
6029	1	2026-09-01	2027-01-20
6030	2	2026-09-01	2027-01-20
6031	1	2026-09-01	2027-01-20
6032	2	2026-09-01	2027-01-20
6033	1	2026-09-01	2027-01-20
6034	2	2026-09-01	2027-01-20
6035	1	2026-09-01	2027-01-20
6036	2	2026-09-01	2027-01-20
6037	1	2026-09-01	2027-01-20
6038	2	2026-09-01	2027-01-20
6039	1	2026-09-01	2027-01-20
6040	2	2026-09-01	2027-01-20
6041	1	2026-09-01	2027-01-20
6042	2	2026-09-01	2027-01-20
6043	1	2026-09-01	2027-01-20
6044	2	2026-09-01	2027-01-20
6045	1	2026-09-01	2027-01-20
6046	2	2026-09-01	2027-01-20
6047	1	2026-09-01	2027-01-20
6048	2	2026-09-01	2027-01-20
6049	1	2026-09-01	2027-01-20
6050	2	2026-09-01	2027-01-20
6051	1	2026-09-01	2027-01-20
6052	2	2026-09-01	2027-01-20
6053	1	2026-09-01	2027-01-20
6054	2	2026-09-01	2027-01-20
6055	1	2026-09-01	2027-01-20
6056	2	2026-09-01	2027-01-20
6057	1	2026-09-01	2027-01-20
6058	2	2026-09-01	2027-01-20
6059	1	2026-09-01	2027-01-20
6060	2	2026-09-01	2027-01-20
6061	1	2026-09-01	2027-01-20
6062	2	2026-09-01	2027-01-20
6063	1	2026-09-01	2027-01-20
6064	2	2026-09-01	2027-01-20
6065	1	2026-09-01	2027-01-20
6066	2	2026-09-01	2027-01-20
6067	1	2026-09-01	2027-01-20
6068	2	2026-09-01	2027-01-20
6069	1	2026-09-01	2027-01-20
6070	2	2026-09-01	2027-01-20
6071	1	2026-09-01	2027-01-20
6072	2	2026-09-01	2027-01-20
6073	1	2026-09-01	2027-01-20
6074	2	2026-09-01	2027-01-20
6075	1	2026-09-01	2027-01-20
6076	2	2026-09-01	2027-01-20
6077	1	2026-09-01	2027-01-20
6078	2	2026-09-01	2027-01-20
6079	1	2026-09-01	2027-01-20
6080	2	2026-09-01	2027-01-20
6081	1	2026-09-01	2027-01-20
6082	2	2026-09-01	2027-01-20
6083	1	2026-09-01	2027-01-20
6084	2	2026-09-01	2027-01-20
6085	1	2026-09-01	2027-01-20
6086	2	2026-09-01	2027-01-20
6087	1	2026-09-01	2027-01-20
6088	2	2026-09-01	2027-01-20
6089	1	2026-09-01	2027-01-20
6090	2	2026-09-01	2027-01-20
6091	1	2026-09-01	2027-01-20
6092	2	2026-09-01	2027-01-20
6093	1	2026-09-01	2027-01-20
6094	2	2026-09-01	2027-01-20
6095	1	2026-09-01	2027-01-20
6096	2	2026-09-01	2027-01-20
6097	1	2026-09-01	2027-01-20
6098	2	2026-09-01	2027-01-20
6099	1	2026-09-01	2027-01-20
6100	2	2026-09-01	2027-01-20
6101	1	2026-09-01	2027-01-20
6102	2	2026-09-01	2027-01-20
6103	1	2026-09-01	2027-01-20
6104	2	2026-09-01	2027-01-20
6105	1	2026-09-01	2027-01-20
6106	2	2026-09-01	2027-01-20
6107	1	2026-09-01	2027-01-20
6108	2	2026-09-01	2027-01-20
6109	1	2026-09-01	2027-01-20
6110	2	2026-09-01	2027-01-20
6111	1	2026-09-01	2027-01-20
6112	2	2026-09-01	2027-01-20
6113	1	2026-09-01	2027-01-20
6114	2	2026-09-01	2027-01-20
6115	1	2026-09-01	2027-01-20
6116	2	2026-09-01	2027-01-20
6117	1	2026-09-01	2027-01-20
6118	2	2026-09-01	2027-01-20
6119	1	2026-09-01	2027-01-20
6120	2	2026-09-01	2027-01-20
6121	1	2026-09-01	2027-01-20
6122	2	2026-09-01	2027-01-20
6123	1	2026-09-01	2027-01-20
6124	2	2026-09-01	2027-01-20
6125	1	2026-09-01	2027-01-20
6126	2	2026-09-01	2027-01-20
6127	1	2026-09-01	2027-01-20
6128	2	2026-09-01	2027-01-20
6129	1	2026-09-01	2027-01-20
6130	2	2026-09-01	2027-01-20
6131	1	2026-09-01	2027-01-20
6132	2	2026-09-01	2027-01-20
6133	1	2026-09-01	2027-01-20
6134	2	2026-09-01	2027-01-20
6135	1	2026-09-01	2027-01-20
6136	2	2026-09-01	2027-01-20
6137	1	2026-09-01	2027-01-20
6138	2	2026-09-01	2027-01-20
6139	1	2026-09-01	2027-01-20
6140	2	2026-09-01	2027-01-20
6141	1	2026-09-01	2027-01-20
6142	2	2026-09-01	2027-01-20
6143	1	2026-09-01	2027-01-20
6144	2	2026-09-01	2027-01-20
6145	1	2026-09-01	2027-01-20
6146	2	2026-09-01	2027-01-20
6147	1	2026-09-01	2027-01-20
6148	2	2026-09-01	2027-01-20
6149	1	2026-09-01	2027-01-20
6150	2	2026-09-01	2027-01-20
6151	1	2026-09-01	2027-01-20
6152	2	2026-09-01	2027-01-20
6153	1	2026-09-01	2027-01-20
6154	2	2026-09-01	2027-01-20
6155	1	2026-09-01	2027-01-20
6156	2	2026-09-01	2027-01-20
6157	1	2026-09-01	2027-01-20
6158	2	2026-09-01	2027-01-20
6159	1	2026-09-01	2027-01-20
6160	2	2026-09-01	2027-01-20
6161	1	2026-09-01	2027-01-20
6162	2	2026-09-01	2027-01-20
6163	1	2026-09-01	2027-01-20
6164	2	2026-09-01	2027-01-20
6165	1	2026-09-01	2027-01-20
6166	2	2026-09-01	2027-01-20
6167	1	2026-09-01	2027-01-20
6168	2	2026-09-01	2027-01-20
6169	1	2026-09-01	2027-01-20
6170	2	2026-09-01	2027-01-20
6171	1	2026-09-01	2027-01-20
6172	2	2026-09-01	2027-01-20
6173	1	2026-09-01	2027-01-20
6174	2	2026-09-01	2027-01-20
6175	1	2026-09-01	2027-01-20
6176	2	2026-09-01	2027-01-20
6177	1	2026-09-01	2027-01-20
6178	2	2026-09-01	2027-01-20
6179	1	2026-09-01	2027-01-20
6180	2	2026-09-01	2027-01-20
6181	1	2026-09-01	2027-01-20
6182	2	2026-09-01	2027-01-20
6183	1	2026-09-01	2027-01-20
6184	2	2026-09-01	2027-01-20
6185	1	2026-09-01	2027-01-20
6186	2	2026-09-01	2027-01-20
6187	1	2026-09-01	2027-01-20
6188	2	2026-09-01	2027-01-20
6189	1	2026-09-01	2027-01-20
6190	2	2026-09-01	2027-01-20
6191	1	2026-09-01	2027-01-20
6192	2	2026-09-01	2027-01-20
6193	1	2026-09-01	2027-01-20
6194	2	2026-09-01	2027-01-20
6195	1	2026-09-01	2027-01-20
6196	2	2026-09-01	2027-01-20
6197	1	2026-09-01	2027-01-20
6198	2	2026-09-01	2027-01-20
6199	1	2026-09-01	2027-01-20
6200	2	2026-09-01	2027-01-20
6201	1	2026-09-01	2027-01-20
6202	2	2026-09-01	2027-01-20
6203	1	2026-09-01	2027-01-20
6204	2	2026-09-01	2027-01-20
6205	1	2026-09-01	2027-01-20
6206	2	2026-09-01	2027-01-20
6207	1	2026-09-01	2027-01-20
6208	2	2026-09-01	2027-01-20
6209	1	2026-09-01	2027-01-20
6210	2	2026-09-01	2027-01-20
6211	1	2026-09-01	2027-01-20
6212	2	2026-09-01	2027-01-20
6213	1	2026-09-01	2027-01-20
6214	2	2026-09-01	2027-01-20
6215	1	2026-09-01	2027-01-20
6216	2	2026-09-01	2027-01-20
6217	1	2026-09-01	2027-01-20
6218	2	2026-09-01	2027-01-20
6219	1	2026-09-01	2027-01-20
6220	2	2026-09-01	2027-01-20
6221	1	2026-09-01	2027-01-20
6222	2	2026-09-01	2027-01-20
6223	1	2026-09-01	2027-01-20
6224	2	2026-09-01	2027-01-20
6225	1	2026-09-01	2027-01-20
6226	2	2026-09-01	2027-01-20
6227	1	2026-09-01	2027-01-20
6228	2	2026-09-01	2027-01-20
6229	1	2026-09-01	2027-01-20
6230	2	2026-09-01	2027-01-20
6231	1	2026-09-01	2027-01-20
6232	2	2026-09-01	2027-01-20
6233	1	2026-09-01	2027-01-20
6234	2	2026-09-01	2027-01-20
6235	1	2026-09-01	2027-01-20
6236	2	2026-09-01	2027-01-20
6237	1	2026-09-01	2027-01-20
6238	2	2026-09-01	2027-01-20
6239	1	2026-09-01	2027-01-20
6240	2	2026-09-01	2027-01-20
6241	1	2026-09-01	2027-01-20
6242	2	2026-09-01	2027-01-20
6243	1	2026-09-01	2027-01-20
6244	2	2026-09-01	2027-01-20
6245	1	2026-09-01	2027-01-20
6246	2	2026-09-01	2027-01-20
6247	1	2026-09-01	2027-01-20
6248	2	2026-09-01	2027-01-20
6249	1	2026-09-01	2027-01-20
6250	2	2026-09-01	2027-01-20
6251	1	2026-09-01	2027-01-20
6252	2	2026-09-01	2027-01-20
6253	1	2026-09-01	2027-01-20
6254	2	2026-09-01	2027-01-20
6255	1	2026-09-01	2027-01-20
6256	2	2026-09-01	2027-01-20
6257	1	2026-09-01	2027-01-20
6258	2	2026-09-01	2027-01-20
6259	1	2026-09-01	2027-01-20
6260	2	2026-09-01	2027-01-20
6261	1	2026-09-01	2027-01-20
6262	2	2026-09-01	2027-01-20
6263	1	2026-09-01	2027-01-20
6264	2	2026-09-01	2027-01-20
6265	1	2026-09-01	2027-01-20
6266	2	2026-09-01	2027-01-20
6267	1	2026-09-01	2027-01-20
6268	2	2026-09-01	2027-01-20
6269	1	2026-09-01	2027-01-20
6270	2	2026-09-01	2027-01-20
6271	1	2026-09-01	2027-01-20
6272	2	2026-09-01	2027-01-20
6273	1	2026-09-01	2027-01-20
6274	2	2026-09-01	2027-01-20
6275	1	2026-09-01	2027-01-20
6276	2	2026-09-01	2027-01-20
6277	1	2026-09-01	2027-01-20
6278	2	2026-09-01	2027-01-20
6279	1	2026-09-01	2027-01-20
6280	2	2026-09-01	2027-01-20
6281	1	2026-09-01	2027-01-20
6282	2	2026-09-01	2027-01-20
6283	1	2026-09-01	2027-01-20
6284	2	2026-09-01	2027-01-20
6285	1	2026-09-01	2027-01-20
6286	2	2026-09-01	2027-01-20
6287	1	2026-09-01	2027-01-20
6288	2	2026-09-01	2027-01-20
6289	1	2026-09-01	2027-01-20
6290	2	2026-09-01	2027-01-20
6291	1	2026-09-01	2027-01-20
6292	2	2026-09-01	2027-01-20
6293	1	2026-09-01	2027-01-20
6294	2	2026-09-01	2027-01-20
6295	1	2026-09-01	2027-01-20
6296	2	2026-09-01	2027-01-20
6297	1	2026-09-01	2027-01-20
6298	2	2026-09-01	2027-01-20
6299	1	2026-09-01	2027-01-20
6300	2	2026-09-01	2027-01-20
6301	1	2026-09-01	2027-01-20
6302	2	2026-09-01	2027-01-20
6303	1	2026-09-01	2027-01-20
6304	2	2026-09-01	2027-01-20
6305	1	2026-09-01	2027-01-20
6306	2	2026-09-01	2027-01-20
6307	1	2026-09-01	2027-01-20
6308	2	2026-09-01	2027-01-20
6309	1	2026-09-01	2027-01-20
6310	2	2026-09-01	2027-01-20
6311	1	2026-09-01	2027-01-20
6312	2	2026-09-01	2027-01-20
6313	1	2026-09-01	2027-01-20
6314	2	2026-09-01	2027-01-20
6315	1	2026-09-01	2027-01-20
6316	2	2026-09-01	2027-01-20
6317	1	2026-09-01	2027-01-20
6318	2	2026-09-01	2027-01-20
6319	1	2026-09-01	2027-01-20
6320	2	2026-09-01	2027-01-20
6321	1	2026-09-01	2027-01-20
6322	2	2026-09-01	2027-01-20
6323	1	2026-09-01	2027-01-20
6324	2	2026-09-01	2027-01-20
6325	1	2026-09-01	2027-01-20
6326	2	2026-09-01	2027-01-20
6327	1	2026-09-01	2027-01-20
6328	2	2026-09-01	2027-01-20
6329	1	2026-09-01	2027-01-20
6330	2	2026-09-01	2027-01-20
6331	1	2026-09-01	2027-01-20
6332	2	2026-09-01	2027-01-20
6333	1	2026-09-01	2027-01-20
6334	2	2026-09-01	2027-01-20
6335	1	2026-09-01	2027-01-20
6336	2	2026-09-01	2027-01-20
6337	1	2026-09-01	2027-01-20
6338	2	2026-09-01	2027-01-20
6339	1	2026-09-01	2027-01-20
6340	2	2026-09-01	2027-01-20
6341	1	2026-09-01	2027-01-20
6342	2	2026-09-01	2027-01-20
6343	1	2026-09-01	2027-01-20
6344	2	2026-09-01	2027-01-20
6345	1	2026-09-01	2027-01-20
6346	2	2026-09-01	2027-01-20
6347	1	2026-09-01	2027-01-20
6348	2	2026-09-01	2027-01-20
6349	1	2026-09-01	2027-01-20
6350	2	2026-09-01	2027-01-20
6351	1	2026-09-01	2027-01-20
6352	2	2026-09-01	2027-01-20
6353	1	2026-09-01	2027-01-20
6354	2	2026-09-01	2027-01-20
6355	1	2026-09-01	2027-01-20
6356	2	2026-09-01	2027-01-20
6357	1	2026-09-01	2027-01-20
6358	2	2026-09-01	2027-01-20
6359	1	2026-09-01	2027-01-20
6360	2	2026-09-01	2027-01-20
6361	1	2026-09-01	2027-01-20
6362	2	2026-09-01	2027-01-20
6363	1	2026-09-01	2027-01-20
6364	2	2026-09-01	2027-01-20
6365	1	2026-09-01	2027-01-20
6366	2	2026-09-01	2027-01-20
6367	1	2026-09-01	2027-01-20
6368	2	2026-09-01	2027-01-20
6369	1	2026-09-01	2027-01-20
6370	2	2026-09-01	2027-01-20
6371	1	2026-09-01	2027-01-20
6372	2	2026-09-01	2027-01-20
6373	1	2026-09-01	2027-01-20
6374	2	2026-09-01	2027-01-20
6375	1	2026-09-01	2027-01-20
6376	2	2026-09-01	2027-01-20
6377	1	2026-09-01	2027-01-20
6378	2	2026-09-01	2027-01-20
6379	1	2026-09-01	2027-01-20
6380	2	2026-09-01	2027-01-20
6381	1	2026-09-01	2027-01-20
6382	2	2026-09-01	2027-01-20
6383	1	2026-09-01	2027-01-20
6384	2	2026-09-01	2027-01-20
6385	1	2026-09-01	2027-01-20
6386	2	2026-09-01	2027-01-20
6387	1	2026-09-01	2027-01-20
6388	2	2026-09-01	2027-01-20
6389	1	2026-09-01	2027-01-20
6390	2	2026-09-01	2027-01-20
6391	1	2026-09-01	2027-01-20
6392	2	2026-09-01	2027-01-20
6393	1	2026-09-01	2027-01-20
6394	2	2026-09-01	2027-01-20
6395	1	2026-09-01	2027-01-20
6396	2	2026-09-01	2027-01-20
6397	1	2026-09-01	2027-01-20
6398	2	2026-09-01	2027-01-20
6399	1	2026-09-01	2027-01-20
6400	2	2026-09-01	2027-01-20
6401	1	2026-09-01	2027-01-20
6402	2	2026-09-01	2027-01-20
6403	1	2026-09-01	2027-01-20
6404	2	2026-09-01	2027-01-20
6405	1	2026-09-01	2027-01-20
6406	2	2026-09-01	2027-01-20
6407	1	2026-09-01	2027-01-20
6408	2	2026-09-01	2027-01-20
6409	1	2026-09-01	2027-01-20
6410	2	2026-09-01	2027-01-20
6411	1	2026-09-01	2027-01-20
6412	2	2026-09-01	2027-01-20
6413	1	2026-09-01	2027-01-20
6414	2	2026-09-01	2027-01-20
6415	1	2026-09-01	2027-01-20
6416	2	2026-09-01	2027-01-20
6417	1	2026-09-01	2027-01-20
6418	2	2026-09-01	2027-01-20
6419	1	2026-09-01	2027-01-20
6420	2	2026-09-01	2027-01-20
6421	1	2026-09-01	2027-01-20
6422	2	2026-09-01	2027-01-20
6423	1	2026-09-01	2027-01-20
6424	2	2026-09-01	2027-01-20
6425	1	2026-09-01	2027-01-20
6426	2	2026-09-01	2027-01-20
6427	1	2026-09-01	2027-01-20
6428	2	2026-09-01	2027-01-20
6429	1	2026-09-01	2027-01-20
6430	2	2026-09-01	2027-01-20
6431	1	2026-09-01	2027-01-20
6432	2	2026-09-01	2027-01-20
6433	1	2026-09-01	2027-01-20
6434	2	2026-09-01	2027-01-20
6435	1	2026-09-01	2027-01-20
6436	2	2026-09-01	2027-01-20
6437	1	2026-09-01	2027-01-20
6438	2	2026-09-01	2027-01-20
6439	1	2026-09-01	2027-01-20
6440	2	2026-09-01	2027-01-20
6441	1	2026-09-01	2027-01-20
6442	2	2026-09-01	2027-01-20
6443	1	2026-09-01	2027-01-20
6444	2	2026-09-01	2027-01-20
6445	1	2026-09-01	2027-01-20
6446	2	2026-09-01	2027-01-20
6447	1	2026-09-01	2027-01-20
6448	2	2026-09-01	2027-01-20
6449	1	2026-09-01	2027-01-20
6450	2	2026-09-01	2027-01-20
6451	1	2026-09-01	2027-01-20
6452	2	2026-09-01	2027-01-20
6453	1	2026-09-01	2027-01-20
6454	2	2026-09-01	2027-01-20
6455	1	2026-09-01	2027-01-20
6456	2	2026-09-01	2027-01-20
6457	1	2026-09-01	2027-01-20
6458	2	2026-09-01	2027-01-20
6459	1	2026-09-01	2027-01-20
6460	2	2026-09-01	2027-01-20
6461	1	2026-09-01	2027-01-20
6462	2	2026-09-01	2027-01-20
6463	1	2026-09-01	2027-01-20
6464	2	2026-09-01	2027-01-20
6465	1	2026-09-01	2027-01-20
6466	2	2026-09-01	2027-01-20
6467	1	2026-09-01	2027-01-20
6468	2	2026-09-01	2027-01-20
6469	1	2026-09-01	2027-01-20
6470	2	2026-09-01	2027-01-20
6471	1	2026-09-01	2027-01-20
6472	2	2026-09-01	2027-01-20
6473	1	2026-09-01	2027-01-20
6474	2	2026-09-01	2027-01-20
6475	1	2026-09-01	2027-01-20
6476	2	2026-09-01	2027-01-20
6477	1	2026-09-01	2027-01-20
6478	2	2026-09-01	2027-01-20
6479	1	2026-09-01	2027-01-20
6480	2	2026-09-01	2027-01-20
6481	1	2026-09-01	2027-01-20
6482	2	2026-09-01	2027-01-20
6483	1	2026-09-01	2027-01-20
6484	2	2026-09-01	2027-01-20
6485	1	2026-09-01	2027-01-20
6486	2	2026-09-01	2027-01-20
6487	1	2026-09-01	2027-01-20
6488	2	2026-09-01	2027-01-20
6489	1	2026-09-01	2027-01-20
6490	2	2026-09-01	2027-01-20
6491	1	2026-09-01	2027-01-20
6492	2	2026-09-01	2027-01-20
6493	1	2026-09-01	2027-01-20
6494	2	2026-09-01	2027-01-20
6495	1	2026-09-01	2027-01-20
6496	2	2026-09-01	2027-01-20
6497	1	2026-09-01	2027-01-20
6498	2	2026-09-01	2027-01-20
6499	1	2026-09-01	2027-01-20
6500	2	2026-09-01	2027-01-20
6501	1	2026-09-01	2027-01-20
6502	2	2026-09-01	2027-01-20
6503	1	2026-09-01	2027-01-20
6504	2	2026-09-01	2027-01-20
6505	1	2026-09-01	2027-01-20
6506	2	2026-09-01	2027-01-20
6507	1	2026-09-01	2027-01-20
6508	2	2026-09-01	2027-01-20
6509	1	2026-09-01	2027-01-20
6510	2	2026-09-01	2027-01-20
6511	1	2026-09-01	2027-01-20
6512	2	2026-09-01	2027-01-20
6513	1	2026-09-01	2027-01-20
6514	2	2026-09-01	2027-01-20
6515	1	2026-09-01	2027-01-20
6516	2	2026-09-01	2027-01-20
6517	1	2026-09-01	2027-01-20
6518	2	2026-09-01	2027-01-20
6519	1	2026-09-01	2027-01-20
6520	2	2026-09-01	2027-01-20
6521	1	2026-09-01	2027-01-20
6522	2	2026-09-01	2027-01-20
6523	1	2026-09-01	2027-01-20
6524	2	2026-09-01	2027-01-20
6525	1	2026-09-01	2027-01-20
6526	2	2026-09-01	2027-01-20
6527	1	2026-09-01	2027-01-20
6528	2	2026-09-01	2027-01-20
6529	1	2026-09-01	2027-01-20
6530	2	2026-09-01	2027-01-20
6531	1	2026-09-01	2027-01-20
6532	2	2026-09-01	2027-01-20
6533	1	2026-09-01	2027-01-20
6534	2	2026-09-01	2027-01-20
6535	1	2026-09-01	2027-01-20
6536	2	2026-09-01	2027-01-20
6537	1	2026-09-01	2027-01-20
6538	2	2026-09-01	2027-01-20
6539	1	2026-09-01	2027-01-20
6540	2	2026-09-01	2027-01-20
6541	1	2026-09-01	2027-01-20
6542	2	2026-09-01	2027-01-20
6543	1	2026-09-01	2027-01-20
6544	2	2026-09-01	2027-01-20
6545	1	2026-09-01	2027-01-20
6546	2	2026-09-01	2027-01-20
6547	1	2026-09-01	2027-01-20
6548	2	2026-09-01	2027-01-20
6549	1	2026-09-01	2027-01-20
6550	2	2026-09-01	2027-01-20
6551	1	2026-09-01	2027-01-20
6552	2	2026-09-01	2027-01-20
6553	1	2026-09-01	2027-01-20
6554	2	2026-09-01	2027-01-20
6555	1	2026-09-01	2027-01-20
6556	2	2026-09-01	2027-01-20
6557	1	2026-09-01	2027-01-20
6558	2	2026-09-01	2027-01-20
6559	1	2026-09-01	2027-01-20
6560	2	2026-09-01	2027-01-20
6561	1	2026-09-01	2027-01-20
6562	2	2026-09-01	2027-01-20
6563	1	2026-09-01	2027-01-20
6564	2	2026-09-01	2027-01-20
6565	1	2026-09-01	2027-01-20
6566	2	2026-09-01	2027-01-20
6567	1	2026-09-01	2027-01-20
6568	2	2026-09-01	2027-01-20
6569	1	2026-09-01	2027-01-20
6570	2	2026-09-01	2027-01-20
6571	1	2026-09-01	2027-01-20
6572	2	2026-09-01	2027-01-20
6573	1	2026-09-01	2027-01-20
6574	2	2026-09-01	2027-01-20
6575	1	2026-09-01	2027-01-20
6576	2	2026-09-01	2027-01-20
6577	1	2026-09-01	2027-01-20
6578	2	2026-09-01	2027-01-20
6579	1	2026-09-01	2027-01-20
6580	2	2026-09-01	2027-01-20
6581	1	2026-09-01	2027-01-20
6582	2	2026-09-01	2027-01-20
6583	1	2026-09-01	2027-01-20
6584	2	2026-09-01	2027-01-20
6585	1	2026-09-01	2027-01-20
6586	2	2026-09-01	2027-01-20
6587	1	2026-09-01	2027-01-20
6588	2	2026-09-01	2027-01-20
6589	1	2026-09-01	2027-01-20
6590	2	2026-09-01	2027-01-20
6591	1	2026-09-01	2027-01-20
6592	2	2026-09-01	2027-01-20
6593	1	2026-09-01	2027-01-20
6594	2	2026-09-01	2027-01-20
6595	1	2026-09-01	2027-01-20
6596	2	2026-09-01	2027-01-20
6597	1	2026-09-01	2027-01-20
6598	2	2026-09-01	2027-01-20
6599	1	2026-09-01	2027-01-20
6600	2	2026-09-01	2027-01-20
6601	1	2026-09-01	2027-01-20
6602	2	2026-09-01	2027-01-20
6603	1	2026-09-01	2027-01-20
6604	2	2026-09-01	2027-01-20
6605	1	2026-09-01	2027-01-20
6606	2	2026-09-01	2027-01-20
6607	1	2026-09-01	2027-01-20
6608	2	2026-09-01	2027-01-20
6609	1	2026-09-01	2027-01-20
6610	2	2026-09-01	2027-01-20
6611	1	2026-09-01	2027-01-20
6612	2	2026-09-01	2027-01-20
6613	1	2026-09-01	2027-01-20
6614	2	2026-09-01	2027-01-20
6615	1	2026-09-01	2027-01-20
6616	2	2026-09-01	2027-01-20
6617	1	2026-09-01	2027-01-20
6618	2	2026-09-01	2027-01-20
6619	1	2026-09-01	2027-01-20
6620	2	2026-09-01	2027-01-20
6621	1	2026-09-01	2027-01-20
6622	2	2026-09-01	2027-01-20
6623	1	2026-09-01	2027-01-20
6624	2	2026-09-01	2027-01-20
6625	1	2026-09-01	2027-01-20
6626	2	2026-09-01	2027-01-20
6627	1	2026-09-01	2027-01-20
6628	2	2026-09-01	2027-01-20
6629	1	2026-09-01	2027-01-20
6630	2	2026-09-01	2027-01-20
6631	1	2026-09-01	2027-01-20
6632	2	2026-09-01	2027-01-20
6633	1	2026-09-01	2027-01-20
6634	2	2026-09-01	2027-01-20
6635	1	2026-09-01	2027-01-20
6636	2	2026-09-01	2027-01-20
6637	1	2026-09-01	2027-01-20
6638	2	2026-09-01	2027-01-20
6639	1	2026-09-01	2027-01-20
6640	2	2026-09-01	2027-01-20
6641	1	2026-09-01	2027-01-20
6642	2	2026-09-01	2027-01-20
6643	1	2026-09-01	2027-01-20
6644	2	2026-09-01	2027-01-20
6645	1	2026-09-01	2027-01-20
6646	2	2026-09-01	2027-01-20
6647	1	2026-09-01	2027-01-20
6648	2	2026-09-01	2027-01-20
6649	1	2026-09-01	2027-01-20
6650	2	2026-09-01	2027-01-20
6651	1	2026-09-01	2027-01-20
6652	2	2026-09-01	2027-01-20
6653	1	2026-09-01	2027-01-20
6654	2	2026-09-01	2027-01-20
6655	1	2026-09-01	2027-01-20
6656	2	2026-09-01	2027-01-20
6657	1	2026-09-01	2027-01-20
6658	2	2026-09-01	2027-01-20
6659	1	2026-09-01	2027-01-20
6660	2	2026-09-01	2027-01-20
6661	1	2026-09-01	2027-01-20
6662	2	2026-09-01	2027-01-20
6663	1	2026-09-01	2027-01-20
6664	2	2026-09-01	2027-01-20
6665	1	2026-09-01	2027-01-20
6666	2	2026-09-01	2027-01-20
6667	1	2026-09-01	2027-01-20
6668	2	2026-09-01	2027-01-20
6669	1	2026-09-01	2027-01-20
6670	2	2026-09-01	2027-01-20
6671	1	2026-09-01	2027-01-20
6672	2	2026-09-01	2027-01-20
6673	1	2026-09-01	2027-01-20
6674	2	2026-09-01	2027-01-20
6675	1	2026-09-01	2027-01-20
6676	2	2026-09-01	2027-01-20
6677	1	2026-09-01	2027-01-20
6678	2	2026-09-01	2027-01-20
6679	1	2026-09-01	2027-01-20
6680	2	2026-09-01	2027-01-20
6681	1	2026-09-01	2027-01-20
6682	2	2026-09-01	2027-01-20
6683	1	2026-09-01	2027-01-20
6684	2	2026-09-01	2027-01-20
6685	1	2026-09-01	2027-01-20
6686	2	2026-09-01	2027-01-20
6687	1	2026-09-01	2027-01-20
6688	2	2026-09-01	2027-01-20
6689	1	2026-09-01	2027-01-20
6690	2	2026-09-01	2027-01-20
6691	1	2026-09-01	2027-01-20
6692	2	2026-09-01	2027-01-20
6693	1	2026-09-01	2027-01-20
6694	2	2026-09-01	2027-01-20
6695	1	2026-09-01	2027-01-20
6696	2	2026-09-01	2027-01-20
6697	1	2026-09-01	2027-01-20
6698	2	2026-09-01	2027-01-20
6699	1	2026-09-01	2027-01-20
6700	2	2026-09-01	2027-01-20
6701	1	2026-09-01	2027-01-20
6702	2	2026-09-01	2027-01-20
6703	1	2026-09-01	2027-01-20
6704	2	2026-09-01	2027-01-20
6705	1	2026-09-01	2027-01-20
6706	2	2026-09-01	2027-01-20
6707	1	2026-09-01	2027-01-20
6708	2	2026-09-01	2027-01-20
6709	1	2026-09-01	2027-01-20
6710	2	2026-09-01	2027-01-20
6711	1	2026-09-01	2027-01-20
6712	2	2026-09-01	2027-01-20
6713	1	2026-09-01	2027-01-20
6714	2	2026-09-01	2027-01-20
6715	1	2026-09-01	2027-01-20
6716	2	2026-09-01	2027-01-20
6717	1	2026-09-01	2027-01-20
6718	2	2026-09-01	2027-01-20
6719	1	2026-09-01	2027-01-20
6720	2	2026-09-01	2027-01-20
6721	1	2026-09-01	2027-01-20
6722	2	2026-09-01	2027-01-20
6723	1	2026-09-01	2027-01-20
6724	2	2026-09-01	2027-01-20
6725	1	2026-09-01	2027-01-20
6726	2	2026-09-01	2027-01-20
6727	1	2026-09-01	2027-01-20
6728	2	2026-09-01	2027-01-20
6729	1	2026-09-01	2027-01-20
6730	2	2026-09-01	2027-01-20
6731	1	2026-09-01	2027-01-20
6732	2	2026-09-01	2027-01-20
6733	1	2026-09-01	2027-01-20
6734	2	2026-09-01	2027-01-20
6735	1	2026-09-01	2027-01-20
6736	2	2026-09-01	2027-01-20
6737	1	2026-09-01	2027-01-20
6738	2	2026-09-01	2027-01-20
6739	1	2026-09-01	2027-01-20
6740	2	2026-09-01	2027-01-20
6741	1	2026-09-01	2027-01-20
6742	2	2026-09-01	2027-01-20
6743	1	2026-09-01	2027-01-20
6744	2	2026-09-01	2027-01-20
6745	1	2026-09-01	2027-01-20
6746	2	2026-09-01	2027-01-20
6747	1	2026-09-01	2027-01-20
6748	2	2026-09-01	2027-01-20
6749	1	2026-09-01	2027-01-20
6750	2	2026-09-01	2027-01-20
6751	1	2026-09-01	2027-01-20
6752	2	2026-09-01	2027-01-20
6753	1	2026-09-01	2027-01-20
6754	2	2026-09-01	2027-01-20
6755	1	2026-09-01	2027-01-20
6756	2	2026-09-01	2027-01-20
6757	1	2026-09-01	2027-01-20
6758	2	2026-09-01	2027-01-20
6759	1	2026-09-01	2027-01-20
6760	2	2026-09-01	2027-01-20
6761	1	2026-09-01	2027-01-20
6762	2	2026-09-01	2027-01-20
6763	1	2026-09-01	2027-01-20
6764	2	2026-09-01	2027-01-20
6765	1	2026-09-01	2027-01-20
6766	2	2026-09-01	2027-01-20
6767	1	2026-09-01	2027-01-20
6768	2	2026-09-01	2027-01-20
6769	1	2026-09-01	2027-01-20
6770	2	2026-09-01	2027-01-20
6771	1	2026-09-01	2027-01-20
6772	2	2026-09-01	2027-01-20
6773	1	2026-09-01	2027-01-20
6774	2	2026-09-01	2027-01-20
6775	1	2026-09-01	2027-01-20
6776	2	2026-09-01	2027-01-20
6777	1	2026-09-01	2027-01-20
6778	2	2026-09-01	2027-01-20
6779	1	2026-09-01	2027-01-20
6780	2	2026-09-01	2027-01-20
6781	1	2026-09-01	2027-01-20
6782	2	2026-09-01	2027-01-20
6783	1	2026-09-01	2027-01-20
6784	2	2026-09-01	2027-01-20
6785	1	2026-09-01	2027-01-20
6786	2	2026-09-01	2027-01-20
6787	1	2026-09-01	2027-01-20
6788	2	2026-09-01	2027-01-20
6789	1	2026-09-01	2027-01-20
6790	2	2026-09-01	2027-01-20
6791	1	2026-09-01	2027-01-20
6792	2	2026-09-01	2027-01-20
6793	1	2026-09-01	2027-01-20
6794	2	2026-09-01	2027-01-20
6795	1	2026-09-01	2027-01-20
6796	2	2026-09-01	2027-01-20
6797	1	2026-09-01	2027-01-20
6798	2	2026-09-01	2027-01-20
6799	1	2026-09-01	2027-01-20
6800	2	2026-09-01	2027-01-20
6801	1	2026-09-01	2027-01-20
6802	2	2026-09-01	2027-01-20
6803	1	2026-09-01	2027-01-20
6804	2	2026-09-01	2027-01-20
6805	1	2026-09-01	2027-01-20
6806	2	2026-09-01	2027-01-20
6807	1	2026-09-01	2027-01-20
6808	2	2026-09-01	2027-01-20
6809	1	2026-09-01	2027-01-20
6810	2	2026-09-01	2027-01-20
6811	1	2026-09-01	2027-01-20
6812	2	2026-09-01	2027-01-20
6813	1	2026-09-01	2027-01-20
6814	2	2026-09-01	2027-01-20
6815	1	2026-09-01	2027-01-20
6816	2	2026-09-01	2027-01-20
6817	1	2026-09-01	2027-01-20
6818	2	2026-09-01	2027-01-20
6819	1	2026-09-01	2027-01-20
6820	2	2026-09-01	2027-01-20
6821	1	2026-09-01	2027-01-20
6822	2	2026-09-01	2027-01-20
6823	1	2026-09-01	2027-01-20
6824	2	2026-09-01	2027-01-20
6825	1	2026-09-01	2027-01-20
6826	2	2026-09-01	2027-01-20
6827	1	2026-09-01	2027-01-20
6828	2	2026-09-01	2027-01-20
6829	1	2026-09-01	2027-01-20
6830	2	2026-09-01	2027-01-20
6831	1	2026-09-01	2027-01-20
6832	2	2026-09-01	2027-01-20
6833	1	2026-09-01	2027-01-20
6834	2	2026-09-01	2027-01-20
6835	1	2026-09-01	2027-01-20
6836	2	2026-09-01	2027-01-20
6837	1	2026-09-01	2027-01-20
6838	2	2026-09-01	2027-01-20
6839	1	2026-09-01	2027-01-20
6840	2	2026-09-01	2027-01-20
6841	1	2026-09-01	2027-01-20
6842	2	2026-09-01	2027-01-20
6843	1	2026-09-01	2027-01-20
6844	2	2026-09-01	2027-01-20
6845	1	2026-09-01	2027-01-20
6846	2	2026-09-01	2027-01-20
6847	1	2026-09-01	2027-01-20
6848	2	2026-09-01	2027-01-20
6849	1	2026-09-01	2027-01-20
6850	2	2026-09-01	2027-01-20
6851	1	2026-09-01	2027-01-20
6852	2	2026-09-01	2027-01-20
6853	1	2026-09-01	2027-01-20
6854	2	2026-09-01	2027-01-20
6855	1	2026-09-01	2027-01-20
6856	2	2026-09-01	2027-01-20
6857	1	2026-09-01	2027-01-20
6858	2	2026-09-01	2027-01-20
6859	1	2026-09-01	2027-01-20
6860	2	2026-09-01	2027-01-20
6861	1	2026-09-01	2027-01-20
6862	2	2026-09-01	2027-01-20
6863	1	2026-09-01	2027-01-20
6864	2	2026-09-01	2027-01-20
6865	1	2026-09-01	2027-01-20
6866	2	2026-09-01	2027-01-20
6867	1	2026-09-01	2027-01-20
6868	2	2026-09-01	2027-01-20
6869	1	2026-09-01	2027-01-20
6870	2	2026-09-01	2027-01-20
6871	1	2026-09-01	2027-01-20
6872	2	2026-09-01	2027-01-20
6873	1	2026-09-01	2027-01-20
6874	2	2026-09-01	2027-01-20
6875	1	2026-09-01	2027-01-20
6876	2	2026-09-01	2027-01-20
6877	1	2026-09-01	2027-01-20
6878	2	2026-09-01	2027-01-20
6879	1	2026-09-01	2027-01-20
6880	2	2026-09-01	2027-01-20
6881	1	2026-09-01	2027-01-20
6882	2	2026-09-01	2027-01-20
6883	1	2026-09-01	2027-01-20
6884	2	2026-09-01	2027-01-20
6885	1	2026-09-01	2027-01-20
6886	2	2026-09-01	2027-01-20
6887	1	2026-09-01	2027-01-20
6888	2	2026-09-01	2027-01-20
6889	1	2026-09-01	2027-01-20
6890	2	2026-09-01	2027-01-20
6891	1	2026-09-01	2027-01-20
6892	2	2026-09-01	2027-01-20
6893	1	2026-09-01	2027-01-20
6894	2	2026-09-01	2027-01-20
6895	1	2026-09-01	2027-01-20
6896	2	2026-09-01	2027-01-20
6897	1	2026-09-01	2027-01-20
6898	2	2026-09-01	2027-01-20
6899	1	2026-09-01	2027-01-20
6900	2	2026-09-01	2027-01-20
6901	1	2026-09-01	2027-01-20
6902	2	2026-09-01	2027-01-20
6903	1	2026-09-01	2027-01-20
6904	2	2026-09-01	2027-01-20
6905	1	2026-09-01	2027-01-20
6906	2	2026-09-01	2027-01-20
6907	1	2026-09-01	2027-01-20
6908	2	2026-09-01	2027-01-20
6909	1	2026-09-01	2027-01-20
6910	2	2026-09-01	2027-01-20
6911	1	2026-09-01	2027-01-20
6912	2	2026-09-01	2027-01-20
6913	1	2026-09-01	2027-01-20
6914	2	2026-09-01	2027-01-20
6915	1	2026-09-01	2027-01-20
6916	2	2026-09-01	2027-01-20
6917	1	2026-09-01	2027-01-20
6918	2	2026-09-01	2027-01-20
6919	1	2026-09-01	2027-01-20
6920	2	2026-09-01	2027-01-20
6921	1	2026-09-01	2027-01-20
6922	2	2026-09-01	2027-01-20
6923	1	2026-09-01	2027-01-20
6924	2	2026-09-01	2027-01-20
6925	1	2026-09-01	2027-01-20
6926	2	2026-09-01	2027-01-20
6927	1	2026-09-01	2027-01-20
6928	2	2026-09-01	2027-01-20
6929	1	2026-09-01	2027-01-20
6930	2	2026-09-01	2027-01-20
6931	1	2026-09-01	2027-01-20
6932	2	2026-09-01	2027-01-20
6933	1	2026-09-01	2027-01-20
6934	2	2026-09-01	2027-01-20
6935	1	2026-09-01	2027-01-20
6936	2	2026-09-01	2027-01-20
6937	1	2026-09-01	2027-01-20
6938	2	2026-09-01	2027-01-20
6939	1	2026-09-01	2027-01-20
6940	2	2026-09-01	2027-01-20
6941	1	2026-09-01	2027-01-20
6942	2	2026-09-01	2027-01-20
6943	1	2026-09-01	2027-01-20
6944	2	2026-09-01	2027-01-20
6945	1	2026-09-01	2027-01-20
6946	2	2026-09-01	2027-01-20
6947	1	2026-09-01	2027-01-20
6948	2	2026-09-01	2027-01-20
6949	1	2026-09-01	2027-01-20
6950	2	2026-09-01	2027-01-20
6951	1	2026-09-01	2027-01-20
6952	2	2026-09-01	2027-01-20
6953	1	2026-09-01	2027-01-20
6954	2	2026-09-01	2027-01-20
6955	1	2026-09-01	2027-01-20
6956	2	2026-09-01	2027-01-20
6957	1	2026-09-01	2027-01-20
6958	2	2026-09-01	2027-01-20
6959	1	2026-09-01	2027-01-20
6960	2	2026-09-01	2027-01-20
6961	1	2026-09-01	2027-01-20
6962	2	2026-09-01	2027-01-20
6963	1	2026-09-01	2027-01-20
6964	2	2026-09-01	2027-01-20
6965	1	2026-09-01	2027-01-20
6966	2	2026-09-01	2027-01-20
6967	1	2026-09-01	2027-01-20
6968	2	2026-09-01	2027-01-20
6969	1	2026-09-01	2027-01-20
6970	2	2026-09-01	2027-01-20
6971	1	2026-09-01	2027-01-20
6972	2	2026-09-01	2027-01-20
6973	1	2026-09-01	2027-01-20
6974	2	2026-09-01	2027-01-20
6975	1	2026-09-01	2027-01-20
6976	2	2026-09-01	2027-01-20
6977	1	2026-09-01	2027-01-20
6978	2	2026-09-01	2027-01-20
6979	1	2026-09-01	2027-01-20
6980	2	2026-09-01	2027-01-20
6981	1	2026-09-01	2027-01-20
6982	2	2026-09-01	2027-01-20
6983	1	2026-09-01	2027-01-20
6984	2	2026-09-01	2027-01-20
6985	1	2026-09-01	2027-01-20
6986	2	2026-09-01	2027-01-20
6987	1	2026-09-01	2027-01-20
6988	2	2026-09-01	2027-01-20
6989	1	2026-09-01	2027-01-20
6990	2	2026-09-01	2027-01-20
6991	1	2026-09-01	2027-01-20
6992	2	2026-09-01	2027-01-20
6993	1	2026-09-01	2027-01-20
6994	2	2026-09-01	2027-01-20
6995	1	2026-09-01	2027-01-20
6996	2	2026-09-01	2027-01-20
6997	1	2026-09-01	2027-01-20
6998	2	2026-09-01	2027-01-20
6999	1	2026-09-01	2027-01-20
7000	2	2026-09-01	2027-01-20
7001	1	2026-09-01	2027-01-20
7002	2	2026-09-01	2027-01-20
7003	1	2026-09-01	2027-01-20
7004	2	2026-09-01	2027-01-20
7005	1	2026-09-01	2027-01-20
7006	2	2026-09-01	2027-01-20
7007	1	2026-09-01	2027-01-20
7008	2	2026-09-01	2027-01-20
7009	1	2026-09-01	2027-01-20
7010	2	2026-09-01	2027-01-20
7011	1	2026-09-01	2027-01-20
7012	2	2026-09-01	2027-01-20
7013	1	2026-09-01	2027-01-20
7014	2	2026-09-01	2027-01-20
7015	1	2026-09-01	2027-01-20
7016	2	2026-09-01	2027-01-20
7017	1	2026-09-01	2027-01-20
7018	2	2026-09-01	2027-01-20
7019	1	2026-09-01	2027-01-20
7020	2	2026-09-01	2027-01-20
7021	1	2026-09-01	2027-01-20
7022	2	2026-09-01	2027-01-20
7023	1	2026-09-01	2027-01-20
7024	2	2026-09-01	2027-01-20
7025	1	2026-09-01	2027-01-20
7026	2	2026-09-01	2027-01-20
7027	1	2026-09-01	2027-01-20
7028	2	2026-09-01	2027-01-20
7029	1	2026-09-01	2027-01-20
7030	2	2026-09-01	2027-01-20
7031	1	2026-09-01	2027-01-20
7032	2	2026-09-01	2027-01-20
7033	1	2026-09-01	2027-01-20
7034	2	2026-09-01	2027-01-20
7035	1	2026-09-01	2027-01-20
7036	2	2026-09-01	2027-01-20
7037	1	2026-09-01	2027-01-20
7038	2	2026-09-01	2027-01-20
7039	1	2026-09-01	2027-01-20
7040	2	2026-09-01	2027-01-20
7041	1	2026-09-01	2027-01-20
7042	2	2026-09-01	2027-01-20
7043	1	2026-09-01	2027-01-20
7044	2	2026-09-01	2027-01-20
7045	1	2026-09-01	2027-01-20
7046	2	2026-09-01	2027-01-20
7047	1	2026-09-01	2027-01-20
7048	2	2026-09-01	2027-01-20
7049	1	2026-09-01	2027-01-20
7050	2	2026-09-01	2027-01-20
7051	1	2026-09-01	2027-01-20
7052	2	2026-09-01	2027-01-20
7053	1	2026-09-01	2027-01-20
7054	2	2026-09-01	2027-01-20
7055	1	2026-09-01	2027-01-20
7056	2	2026-09-01	2027-01-20
7057	1	2026-09-01	2027-01-20
7058	2	2026-09-01	2027-01-20
7059	1	2026-09-01	2027-01-20
7060	2	2026-09-01	2027-01-20
7061	1	2026-09-01	2027-01-20
7062	2	2026-09-01	2027-01-20
7063	1	2026-09-01	2027-01-20
7064	2	2026-09-01	2027-01-20
7065	1	2026-09-01	2027-01-20
7066	2	2026-09-01	2027-01-20
7067	1	2026-09-01	2027-01-20
7068	2	2026-09-01	2027-01-20
7069	1	2026-09-01	2027-01-20
7070	2	2026-09-01	2027-01-20
7071	1	2026-09-01	2027-01-20
7072	2	2026-09-01	2027-01-20
7073	1	2026-09-01	2027-01-20
7074	2	2026-09-01	2027-01-20
7075	1	2026-09-01	2027-01-20
7076	2	2026-09-01	2027-01-20
7077	1	2026-09-01	2027-01-20
7078	2	2026-09-01	2027-01-20
7079	1	2026-09-01	2027-01-20
7080	2	2026-09-01	2027-01-20
7081	1	2026-09-01	2027-01-20
7082	2	2026-09-01	2027-01-20
7083	1	2026-09-01	2027-01-20
7084	2	2026-09-01	2027-01-20
7085	1	2026-09-01	2027-01-20
7086	2	2026-09-01	2027-01-20
7087	1	2026-09-01	2027-01-20
7088	2	2026-09-01	2027-01-20
7089	1	2026-09-01	2027-01-20
7090	2	2026-09-01	2027-01-20
7091	1	2026-09-01	2027-01-20
7092	2	2026-09-01	2027-01-20
7093	1	2026-09-01	2027-01-20
7094	2	2026-09-01	2027-01-20
7095	1	2026-09-01	2027-01-20
7096	2	2026-09-01	2027-01-20
7097	1	2026-09-01	2027-01-20
7098	2	2026-09-01	2027-01-20
7099	1	2026-09-01	2027-01-20
7100	2	2026-09-01	2027-01-20
7101	1	2026-09-01	2027-01-20
7102	2	2026-09-01	2027-01-20
7103	1	2026-09-01	2027-01-20
7104	2	2026-09-01	2027-01-20
7105	1	2026-09-01	2027-01-20
7106	2	2026-09-01	2027-01-20
7107	1	2026-09-01	2027-01-20
7108	2	2026-09-01	2027-01-20
7109	1	2026-09-01	2027-01-20
7110	2	2026-09-01	2027-01-20
7111	1	2026-09-01	2027-01-20
7112	2	2026-09-01	2027-01-20
7113	1	2026-09-01	2027-01-20
7114	2	2026-09-01	2027-01-20
7115	1	2026-09-01	2027-01-20
7116	2	2026-09-01	2027-01-20
7117	1	2026-09-01	2027-01-20
7118	2	2026-09-01	2027-01-20
7119	1	2026-09-01	2027-01-20
7120	2	2026-09-01	2027-01-20
7121	1	2026-09-01	2027-01-20
7122	2	2026-09-01	2027-01-20
7123	1	2026-09-01	2027-01-20
7124	2	2026-09-01	2027-01-20
7125	1	2026-09-01	2027-01-20
7126	2	2026-09-01	2027-01-20
7127	1	2026-09-01	2027-01-20
7128	2	2026-09-01	2027-01-20
7129	1	2026-09-01	2027-01-20
7130	2	2026-09-01	2027-01-20
7131	1	2026-09-01	2027-01-20
7132	2	2026-09-01	2027-01-20
7133	1	2026-09-01	2027-01-20
7134	2	2026-09-01	2027-01-20
7135	1	2026-09-01	2027-01-20
7136	2	2026-09-01	2027-01-20
7137	1	2026-09-01	2027-01-20
7138	2	2026-09-01	2027-01-20
7139	1	2026-09-01	2027-01-20
7140	2	2026-09-01	2027-01-20
7141	1	2026-09-01	2027-01-20
7142	2	2026-09-01	2027-01-20
7143	1	2026-09-01	2027-01-20
7144	2	2026-09-01	2027-01-20
7145	1	2026-09-01	2027-01-20
7146	2	2026-09-01	2027-01-20
7147	1	2026-09-01	2027-01-20
7148	2	2026-09-01	2027-01-20
7149	1	2026-09-01	2027-01-20
7150	2	2026-09-01	2027-01-20
7151	1	2026-09-01	2027-01-20
7152	2	2026-09-01	2027-01-20
7153	1	2026-09-01	2027-01-20
7154	2	2026-09-01	2027-01-20
7155	1	2026-09-01	2027-01-20
7156	2	2026-09-01	2027-01-20
7157	1	2026-09-01	2027-01-20
7158	2	2026-09-01	2027-01-20
7159	1	2026-09-01	2027-01-20
7160	2	2026-09-01	2027-01-20
7161	1	2026-09-01	2027-01-20
7162	2	2026-09-01	2027-01-20
7163	1	2026-09-01	2027-01-20
7164	2	2026-09-01	2027-01-20
7165	1	2026-09-01	2027-01-20
7166	2	2026-09-01	2027-01-20
7167	1	2026-09-01	2027-01-20
7168	2	2026-09-01	2027-01-20
7169	1	2026-09-01	2027-01-20
7170	2	2026-09-01	2027-01-20
7171	1	2026-09-01	2027-01-20
7172	2	2026-09-01	2027-01-20
7173	1	2026-09-01	2027-01-20
7174	2	2026-09-01	2027-01-20
7175	1	2026-09-01	2027-01-20
7176	2	2026-09-01	2027-01-20
7177	1	2026-09-01	2027-01-20
7178	2	2026-09-01	2027-01-20
7179	1	2026-09-01	2027-01-20
7180	2	2026-09-01	2027-01-20
7181	1	2026-09-01	2027-01-20
7182	2	2026-09-01	2027-01-20
7183	1	2026-09-01	2027-01-20
7184	2	2026-09-01	2027-01-20
7185	1	2026-09-01	2027-01-20
7186	2	2026-09-01	2027-01-20
7187	1	2026-09-01	2027-01-20
7188	2	2026-09-01	2027-01-20
7189	1	2026-09-01	2027-01-20
7190	2	2026-09-01	2027-01-20
7191	1	2026-09-01	2027-01-20
7192	2	2026-09-01	2027-01-20
7193	1	2026-09-01	2027-01-20
7194	2	2026-09-01	2027-01-20
7195	1	2026-09-01	2027-01-20
7196	2	2026-09-01	2027-01-20
7197	1	2026-09-01	2027-01-20
7198	2	2026-09-01	2027-01-20
7199	1	2026-09-01	2027-01-20
7200	2	2026-09-01	2027-01-20
7201	1	2026-09-01	2027-01-20
7202	2	2026-09-01	2027-01-20
7203	1	2026-09-01	2027-01-20
7204	2	2026-09-01	2027-01-20
7205	1	2026-09-01	2027-01-20
7206	2	2026-09-01	2027-01-20
7207	1	2026-09-01	2027-01-20
7208	2	2026-09-01	2027-01-20
7209	1	2026-09-01	2027-01-20
7210	2	2026-09-01	2027-01-20
7211	1	2026-09-01	2027-01-20
7212	2	2026-09-01	2027-01-20
7213	1	2026-09-01	2027-01-20
7214	2	2026-09-01	2027-01-20
7215	1	2026-09-01	2027-01-20
7216	2	2026-09-01	2027-01-20
7217	1	2026-09-01	2027-01-20
7218	2	2026-09-01	2027-01-20
7219	1	2026-09-01	2027-01-20
7220	2	2026-09-01	2027-01-20
7221	1	2026-09-01	2027-01-20
7222	2	2026-09-01	2027-01-20
7223	1	2026-09-01	2027-01-20
7224	2	2026-09-01	2027-01-20
7225	1	2026-09-01	2027-01-20
7226	2	2026-09-01	2027-01-20
7227	1	2026-09-01	2027-01-20
7228	2	2026-09-01	2027-01-20
7229	1	2026-09-01	2027-01-20
7230	2	2026-09-01	2027-01-20
7231	1	2026-09-01	2027-01-20
7232	2	2026-09-01	2027-01-20
7233	1	2026-09-01	2027-01-20
7234	2	2026-09-01	2027-01-20
7235	1	2026-09-01	2027-01-20
7236	2	2026-09-01	2027-01-20
7237	1	2026-09-01	2027-01-20
7238	2	2026-09-01	2027-01-20
7239	1	2026-09-01	2027-01-20
7240	2	2026-09-01	2027-01-20
7241	1	2026-09-01	2027-01-20
7242	2	2026-09-01	2027-01-20
7243	1	2026-09-01	2027-01-20
7244	2	2026-09-01	2027-01-20
7245	1	2026-09-01	2027-01-20
7246	2	2026-09-01	2027-01-20
7247	1	2026-09-01	2027-01-20
7248	2	2026-09-01	2027-01-20
7249	1	2026-09-01	2027-01-20
7250	2	2026-09-01	2027-01-20
7251	1	2026-09-01	2027-01-20
7252	2	2026-09-01	2027-01-20
7253	1	2026-09-01	2027-01-20
7254	2	2026-09-01	2027-01-20
7255	1	2026-09-01	2027-01-20
7256	2	2026-09-01	2027-01-20
7257	1	2026-09-01	2027-01-20
7258	2	2026-09-01	2027-01-20
7259	1	2026-09-01	2027-01-20
7260	2	2026-09-01	2027-01-20
7261	1	2026-09-01	2027-01-20
7262	2	2026-09-01	2027-01-20
7263	1	2026-09-01	2027-01-20
7264	2	2026-09-01	2027-01-20
7265	1	2026-09-01	2027-01-20
7266	2	2026-09-01	2027-01-20
7267	1	2026-09-01	2027-01-20
7268	2	2026-09-01	2027-01-20
7269	1	2026-09-01	2027-01-20
7270	2	2026-09-01	2027-01-20
7271	1	2026-09-01	2027-01-20
7272	2	2026-09-01	2027-01-20
7273	1	2026-09-01	2027-01-20
7274	2	2026-09-01	2027-01-20
7275	1	2026-09-01	2027-01-20
7276	2	2026-09-01	2027-01-20
7277	1	2026-09-01	2027-01-20
7278	2	2026-09-01	2027-01-20
7279	1	2026-09-01	2027-01-20
7280	2	2026-09-01	2027-01-20
7281	1	2026-09-01	2027-01-20
7282	2	2026-09-01	2027-01-20
7283	1	2026-09-01	2027-01-20
7284	2	2026-09-01	2027-01-20
7285	1	2026-09-01	2027-01-20
7286	2	2026-09-01	2027-01-20
7287	1	2026-09-01	2027-01-20
7288	2	2026-09-01	2027-01-20
7289	1	2026-09-01	2027-01-20
7290	2	2026-09-01	2027-01-20
7291	1	2026-09-01	2027-01-20
7292	2	2026-09-01	2027-01-20
7293	1	2026-09-01	2027-01-20
7294	2	2026-09-01	2027-01-20
7295	1	2026-09-01	2027-01-20
7296	2	2026-09-01	2027-01-20
7297	1	2026-09-01	2027-01-20
7298	2	2026-09-01	2027-01-20
7299	1	2026-09-01	2027-01-20
7300	2	2026-09-01	2027-01-20
7301	1	2026-09-01	2027-01-20
7302	2	2026-09-01	2027-01-20
7303	1	2026-09-01	2027-01-20
7304	2	2026-09-01	2027-01-20
7305	1	2026-09-01	2027-01-20
7306	2	2026-09-01	2027-01-20
7307	1	2026-09-01	2027-01-20
7308	2	2026-09-01	2027-01-20
7309	1	2026-09-01	2027-01-20
7310	2	2026-09-01	2027-01-20
7311	1	2026-09-01	2027-01-20
7312	2	2026-09-01	2027-01-20
7313	1	2026-09-01	2027-01-20
7314	2	2026-09-01	2027-01-20
7315	1	2026-09-01	2027-01-20
7316	2	2026-09-01	2027-01-20
7317	1	2026-09-01	2027-01-20
7318	2	2026-09-01	2027-01-20
7319	1	2026-09-01	2027-01-20
7320	2	2026-09-01	2027-01-20
7321	1	2026-09-01	2027-01-20
7322	2	2026-09-01	2027-01-20
7323	1	2026-09-01	2027-01-20
7324	2	2026-09-01	2027-01-20
7325	1	2026-09-01	2027-01-20
7326	2	2026-09-01	2027-01-20
7327	1	2026-09-01	2027-01-20
7328	2	2026-09-01	2027-01-20
7329	1	2026-09-01	2027-01-20
7330	2	2026-09-01	2027-01-20
7331	1	2026-09-01	2027-01-20
7332	2	2026-09-01	2027-01-20
7333	1	2026-09-01	2027-01-20
7334	2	2026-09-01	2027-01-20
7335	1	2026-09-01	2027-01-20
7336	2	2026-09-01	2027-01-20
7337	1	2026-09-01	2027-01-20
7338	2	2026-09-01	2027-01-20
7339	1	2026-09-01	2027-01-20
7340	2	2026-09-01	2027-01-20
7341	1	2026-09-01	2027-01-20
7342	2	2026-09-01	2027-01-20
7343	1	2026-09-01	2027-01-20
7344	2	2026-09-01	2027-01-20
7345	1	2026-09-01	2027-01-20
7346	2	2026-09-01	2027-01-20
7347	1	2026-09-01	2027-01-20
7348	2	2026-09-01	2027-01-20
7349	1	2026-09-01	2027-01-20
7350	2	2026-09-01	2027-01-20
7351	1	2026-09-01	2027-01-20
7352	2	2026-09-01	2027-01-20
7353	1	2026-09-01	2027-01-20
7354	2	2026-09-01	2027-01-20
7355	1	2026-09-01	2027-01-20
7356	2	2026-09-01	2027-01-20
7357	1	2026-09-01	2027-01-20
7358	2	2026-09-01	2027-01-20
7359	1	2026-09-01	2027-01-20
7360	2	2026-09-01	2027-01-20
7361	1	2026-09-01	2027-01-20
7362	2	2026-09-01	2027-01-20
7363	1	2026-09-01	2027-01-20
7364	2	2026-09-01	2027-01-20
7365	1	2026-09-01	2027-01-20
7366	2	2026-09-01	2027-01-20
7367	1	2026-09-01	2027-01-20
7368	2	2026-09-01	2027-01-20
7369	1	2026-09-01	2027-01-20
7370	2	2026-09-01	2027-01-20
7371	1	2026-09-01	2027-01-20
7372	2	2026-09-01	2027-01-20
7373	1	2026-09-01	2027-01-20
7374	2	2026-09-01	2027-01-20
7375	1	2026-09-01	2027-01-20
7376	2	2026-09-01	2027-01-20
7377	1	2026-09-01	2027-01-20
7378	2	2026-09-01	2027-01-20
7379	1	2026-09-01	2027-01-20
7380	2	2026-09-01	2027-01-20
7381	1	2026-09-01	2027-01-20
7382	2	2026-09-01	2027-01-20
7383	1	2026-09-01	2027-01-20
7384	2	2026-09-01	2027-01-20
7385	1	2026-09-01	2027-01-20
7386	2	2026-09-01	2027-01-20
7387	1	2026-09-01	2027-01-20
7388	2	2026-09-01	2027-01-20
7389	1	2026-09-01	2027-01-20
7390	2	2026-09-01	2027-01-20
7391	1	2026-09-01	2027-01-20
7392	2	2026-09-01	2027-01-20
7393	1	2026-09-01	2027-01-20
7394	2	2026-09-01	2027-01-20
7395	1	2026-09-01	2027-01-20
7396	2	2026-09-01	2027-01-20
7397	1	2026-09-01	2027-01-20
7398	2	2026-09-01	2027-01-20
7399	1	2026-09-01	2027-01-20
7400	2	2026-09-01	2027-01-20
7401	1	2026-09-01	2027-01-20
7402	2	2026-09-01	2027-01-20
7403	1	2026-09-01	2027-01-20
7404	2	2026-09-01	2027-01-20
7405	1	2026-09-01	2027-01-20
7406	2	2026-09-01	2027-01-20
7407	1	2026-09-01	2027-01-20
7408	2	2026-09-01	2027-01-20
7409	1	2026-09-01	2027-01-20
7410	2	2026-09-01	2027-01-20
7411	1	2026-09-01	2027-01-20
7412	2	2026-09-01	2027-01-20
7413	1	2026-09-01	2027-01-20
7414	2	2026-09-01	2027-01-20
7415	1	2026-09-01	2027-01-20
7416	2	2026-09-01	2027-01-20
7417	1	2026-09-01	2027-01-20
7418	2	2026-09-01	2027-01-20
7419	1	2026-09-01	2027-01-20
7420	2	2026-09-01	2027-01-20
7421	1	2026-09-01	2027-01-20
7422	2	2026-09-01	2027-01-20
7423	1	2026-09-01	2027-01-20
7424	2	2026-09-01	2027-01-20
7425	1	2026-09-01	2027-01-20
7426	2	2026-09-01	2027-01-20
7427	1	2026-09-01	2027-01-20
7428	2	2026-09-01	2027-01-20
7429	1	2026-09-01	2027-01-20
7430	2	2026-09-01	2027-01-20
7431	1	2026-09-01	2027-01-20
7432	2	2026-09-01	2027-01-20
7433	1	2026-09-01	2027-01-20
7434	2	2026-09-01	2027-01-20
7435	1	2026-09-01	2027-01-20
7436	2	2026-09-01	2027-01-20
7437	1	2026-09-01	2027-01-20
7438	2	2026-09-01	2027-01-20
7439	1	2026-09-01	2027-01-20
7440	2	2026-09-01	2027-01-20
7441	1	2026-09-01	2027-01-20
7442	2	2026-09-01	2027-01-20
7443	1	2026-09-01	2027-01-20
7444	2	2026-09-01	2027-01-20
7445	1	2026-09-01	2027-01-20
7446	2	2026-09-01	2027-01-20
7447	1	2026-09-01	2027-01-20
7448	2	2026-09-01	2027-01-20
7449	1	2026-09-01	2027-01-20
7450	2	2026-09-01	2027-01-20
7451	1	2026-09-01	2027-01-20
7452	2	2026-09-01	2027-01-20
7453	1	2026-09-01	2027-01-20
7454	2	2026-09-01	2027-01-20
7455	1	2026-09-01	2027-01-20
7456	2	2026-09-01	2027-01-20
7457	1	2026-09-01	2027-01-20
7458	2	2026-09-01	2027-01-20
7459	1	2026-09-01	2027-01-20
7460	2	2026-09-01	2027-01-20
7461	1	2026-09-01	2027-01-20
7462	2	2026-09-01	2027-01-20
7463	1	2026-09-01	2027-01-20
7464	2	2026-09-01	2027-01-20
7465	1	2026-09-01	2027-01-20
7466	2	2026-09-01	2027-01-20
7467	1	2026-09-01	2027-01-20
7468	2	2026-09-01	2027-01-20
7469	1	2026-09-01	2027-01-20
7470	2	2026-09-01	2027-01-20
7471	1	2026-09-01	2027-01-20
7472	2	2026-09-01	2027-01-20
7473	1	2026-09-01	2027-01-20
7474	2	2026-09-01	2027-01-20
7475	1	2026-09-01	2027-01-20
7476	2	2026-09-01	2027-01-20
7477	1	2026-09-01	2027-01-20
7478	2	2026-09-01	2027-01-20
7479	1	2026-09-01	2027-01-20
7480	2	2026-09-01	2027-01-20
7481	1	2026-09-01	2027-01-20
7482	2	2026-09-01	2027-01-20
7483	1	2026-09-01	2027-01-20
7484	2	2026-09-01	2027-01-20
7485	1	2026-09-01	2027-01-20
7486	2	2026-09-01	2027-01-20
7487	1	2026-09-01	2027-01-20
7488	2	2026-09-01	2027-01-20
7489	1	2026-09-01	2027-01-20
7490	2	2026-09-01	2027-01-20
7491	1	2026-09-01	2027-01-20
7492	2	2026-09-01	2027-01-20
7493	1	2026-09-01	2027-01-20
7494	2	2026-09-01	2027-01-20
7495	1	2026-09-01	2027-01-20
7496	2	2026-09-01	2027-01-20
7497	1	2026-09-01	2027-01-20
7498	2	2026-09-01	2027-01-20
7499	1	2026-09-01	2027-01-20
7500	2	2026-09-01	2027-01-20
7501	1	2026-09-01	2027-01-20
7502	2	2026-09-01	2027-01-20
7503	1	2026-09-01	2027-01-20
7504	2	2026-09-01	2027-01-20
7505	1	2026-09-01	2027-01-20
7506	2	2026-09-01	2027-01-20
7507	1	2026-09-01	2027-01-20
7508	2	2026-09-01	2027-01-20
7509	1	2026-09-01	2027-01-20
7510	2	2026-09-01	2027-01-20
7511	1	2026-09-01	2027-01-20
7512	2	2026-09-01	2027-01-20
7513	1	2026-09-01	2027-01-20
7514	2	2026-09-01	2027-01-20
7515	1	2026-09-01	2027-01-20
7516	2	2026-09-01	2027-01-20
7517	1	2026-09-01	2027-01-20
7518	2	2026-09-01	2027-01-20
7519	1	2026-09-01	2027-01-20
7520	2	2026-09-01	2027-01-20
7521	1	2026-09-01	2027-01-20
7522	2	2026-09-01	2027-01-20
7523	1	2026-09-01	2027-01-20
7524	2	2026-09-01	2027-01-20
7525	1	2026-09-01	2027-01-20
7526	2	2026-09-01	2027-01-20
7527	1	2026-09-01	2027-01-20
7528	2	2026-09-01	2027-01-20
7529	1	2026-09-01	2027-01-20
7530	2	2026-09-01	2027-01-20
7531	1	2026-09-01	2027-01-20
7532	2	2026-09-01	2027-01-20
7533	1	2026-09-01	2027-01-20
7534	2	2026-09-01	2027-01-20
7535	1	2026-09-01	2027-01-20
7536	2	2026-09-01	2027-01-20
7537	1	2026-09-01	2027-01-20
7538	2	2026-09-01	2027-01-20
7539	1	2026-09-01	2027-01-20
7540	2	2026-09-01	2027-01-20
7541	1	2026-09-01	2027-01-20
7542	2	2026-09-01	2027-01-20
7543	1	2026-09-01	2027-01-20
7544	2	2026-09-01	2027-01-20
7545	1	2026-09-01	2027-01-20
7546	2	2026-09-01	2027-01-20
7547	1	2026-09-01	2027-01-20
7548	2	2026-09-01	2027-01-20
7549	1	2026-09-01	2027-01-20
7550	2	2026-09-01	2027-01-20
7551	1	2026-09-01	2027-01-20
7552	2	2026-09-01	2027-01-20
7553	1	2026-09-01	2027-01-20
7554	2	2026-09-01	2027-01-20
7555	1	2026-09-01	2027-01-20
7556	2	2026-09-01	2027-01-20
7557	1	2026-09-01	2027-01-20
7558	2	2026-09-01	2027-01-20
7559	1	2026-09-01	2027-01-20
7560	2	2026-09-01	2027-01-20
7561	1	2026-09-01	2027-01-20
7562	2	2026-09-01	2027-01-20
7563	1	2026-09-01	2027-01-20
7564	2	2026-09-01	2027-01-20
7565	1	2026-09-01	2027-01-20
7566	2	2026-09-01	2027-01-20
7567	1	2026-09-01	2027-01-20
7568	2	2026-09-01	2027-01-20
7569	1	2026-09-01	2027-01-20
7570	2	2026-09-01	2027-01-20
7571	1	2026-09-01	2027-01-20
7572	2	2026-09-01	2027-01-20
7573	1	2026-09-01	2027-01-20
7574	2	2026-09-01	2027-01-20
7575	1	2026-09-01	2027-01-20
7576	2	2026-09-01	2027-01-20
7577	1	2026-09-01	2027-01-20
7578	2	2026-09-01	2027-01-20
7579	1	2026-09-01	2027-01-20
7580	2	2026-09-01	2027-01-20
7581	1	2026-09-01	2027-01-20
7582	2	2026-09-01	2027-01-20
7583	1	2026-09-01	2027-01-20
7584	2	2026-09-01	2027-01-20
7585	1	2026-09-01	2027-01-20
7586	2	2026-09-01	2027-01-20
7587	1	2026-09-01	2027-01-20
7588	2	2026-09-01	2027-01-20
7589	1	2026-09-01	2027-01-20
7590	2	2026-09-01	2027-01-20
7591	1	2026-09-01	2027-01-20
7592	2	2026-09-01	2027-01-20
7593	1	2026-09-01	2027-01-20
7594	2	2026-09-01	2027-01-20
7595	1	2026-09-01	2027-01-20
7596	2	2026-09-01	2027-01-20
7597	1	2026-09-01	2027-01-20
7598	2	2026-09-01	2027-01-20
7599	1	2026-09-01	2027-01-20
7600	2	2026-09-01	2027-01-20
7601	1	2026-09-01	2027-01-20
7602	2	2026-09-01	2027-01-20
7603	1	2026-09-01	2027-01-20
7604	2	2026-09-01	2027-01-20
7605	1	2026-09-01	2027-01-20
7606	2	2026-09-01	2027-01-20
7607	1	2026-09-01	2027-01-20
7608	2	2026-09-01	2027-01-20
7609	1	2026-09-01	2027-01-20
7610	2	2026-09-01	2027-01-20
7611	1	2026-09-01	2027-01-20
7612	2	2026-09-01	2027-01-20
7613	1	2026-09-01	2027-01-20
7614	2	2026-09-01	2027-01-20
7615	1	2026-09-01	2027-01-20
7616	2	2026-09-01	2027-01-20
7617	1	2026-09-01	2027-01-20
7618	2	2026-09-01	2027-01-20
7619	1	2026-09-01	2027-01-20
7620	2	2026-09-01	2027-01-20
7621	1	2026-09-01	2027-01-20
7622	2	2026-09-01	2027-01-20
7623	1	2026-09-01	2027-01-20
7624	2	2026-09-01	2027-01-20
7625	1	2026-09-01	2027-01-20
7626	2	2026-09-01	2027-01-20
7627	1	2026-09-01	2027-01-20
7628	2	2026-09-01	2027-01-20
7629	1	2026-09-01	2027-01-20
7630	2	2026-09-01	2027-01-20
7631	1	2026-09-01	2027-01-20
7632	2	2026-09-01	2027-01-20
7633	1	2026-09-01	2027-01-20
7634	2	2026-09-01	2027-01-20
7635	1	2026-09-01	2027-01-20
7636	2	2026-09-01	2027-01-20
7637	1	2026-09-01	2027-01-20
7638	2	2026-09-01	2027-01-20
7639	1	2026-09-01	2027-01-20
7640	2	2026-09-01	2027-01-20
7641	1	2026-09-01	2027-01-20
7642	2	2026-09-01	2027-01-20
7643	1	2026-09-01	2027-01-20
7644	2	2026-09-01	2027-01-20
7645	1	2026-09-01	2027-01-20
7646	2	2026-09-01	2027-01-20
7647	1	2026-09-01	2027-01-20
7648	2	2026-09-01	2027-01-20
7649	1	2026-09-01	2027-01-20
7650	2	2026-09-01	2027-01-20
7651	1	2026-09-01	2027-01-20
7652	2	2026-09-01	2027-01-20
7653	1	2026-09-01	2027-01-20
7654	2	2026-09-01	2027-01-20
7655	1	2026-09-01	2027-01-20
7656	2	2026-09-01	2027-01-20
7657	1	2026-09-01	2027-01-20
7658	2	2026-09-01	2027-01-20
7659	1	2026-09-01	2027-01-20
7660	2	2026-09-01	2027-01-20
7661	1	2026-09-01	2027-01-20
7662	2	2026-09-01	2027-01-20
7663	1	2026-09-01	2027-01-20
7664	2	2026-09-01	2027-01-20
7665	1	2026-09-01	2027-01-20
7666	2	2026-09-01	2027-01-20
7667	1	2026-09-01	2027-01-20
7668	2	2026-09-01	2027-01-20
7669	1	2026-09-01	2027-01-20
7670	2	2026-09-01	2027-01-20
7671	1	2026-09-01	2027-01-20
7672	2	2026-09-01	2027-01-20
7673	1	2026-09-01	2027-01-20
7674	2	2026-09-01	2027-01-20
7675	1	2026-09-01	2027-01-20
7676	2	2026-09-01	2027-01-20
7677	1	2026-09-01	2027-01-20
7678	2	2026-09-01	2027-01-20
7679	1	2026-09-01	2027-01-20
7680	2	2026-09-01	2027-01-20
7681	1	2026-09-01	2027-01-20
7682	2	2026-09-01	2027-01-20
7683	1	2026-09-01	2027-01-20
7684	2	2026-09-01	2027-01-20
7685	1	2026-09-01	2027-01-20
7686	2	2026-09-01	2027-01-20
7687	1	2026-09-01	2027-01-20
7688	2	2026-09-01	2027-01-20
7689	1	2026-09-01	2027-01-20
7690	2	2026-09-01	2027-01-20
7691	1	2026-09-01	2027-01-20
7692	2	2026-09-01	2027-01-20
7693	1	2026-09-01	2027-01-20
7694	2	2026-09-01	2027-01-20
7695	1	2026-09-01	2027-01-20
7696	2	2026-09-01	2027-01-20
7697	1	2026-09-01	2027-01-20
7698	2	2026-09-01	2027-01-20
7699	1	2026-09-01	2027-01-20
7700	2	2026-09-01	2027-01-20
7701	1	2026-09-01	2027-01-20
7702	2	2026-09-01	2027-01-20
7703	1	2026-09-01	2027-01-20
7704	2	2026-09-01	2027-01-20
7705	1	2026-09-01	2027-01-20
7706	2	2026-09-01	2027-01-20
7707	1	2026-09-01	2027-01-20
7708	2	2026-09-01	2027-01-20
7709	1	2026-09-01	2027-01-20
7710	2	2026-09-01	2027-01-20
7711	1	2026-09-01	2027-01-20
7712	2	2026-09-01	2027-01-20
7713	1	2026-09-01	2027-01-20
7714	2	2026-09-01	2027-01-20
7715	1	2026-09-01	2027-01-20
7716	2	2026-09-01	2027-01-20
7717	1	2026-09-01	2027-01-20
7718	2	2026-09-01	2027-01-20
7719	1	2026-09-01	2027-01-20
7720	2	2026-09-01	2027-01-20
7721	1	2026-09-01	2027-01-20
7722	2	2026-09-01	2027-01-20
7723	1	2026-09-01	2027-01-20
7724	2	2026-09-01	2027-01-20
7725	1	2026-09-01	2027-01-20
7726	2	2026-09-01	2027-01-20
7727	1	2026-09-01	2027-01-20
7728	2	2026-09-01	2027-01-20
7729	1	2026-09-01	2027-01-20
7730	2	2026-09-01	2027-01-20
7731	1	2026-09-01	2027-01-20
7732	2	2026-09-01	2027-01-20
7733	1	2026-09-01	2027-01-20
7734	2	2026-09-01	2027-01-20
7735	1	2026-09-01	2027-01-20
7736	2	2026-09-01	2027-01-20
7737	1	2026-09-01	2027-01-20
7738	2	2026-09-01	2027-01-20
7739	1	2026-09-01	2027-01-20
7740	2	2026-09-01	2027-01-20
7741	1	2026-09-01	2027-01-20
7742	2	2026-09-01	2027-01-20
7743	1	2026-09-01	2027-01-20
7744	2	2026-09-01	2027-01-20
7745	1	2026-09-01	2027-01-20
7746	2	2026-09-01	2027-01-20
7747	1	2026-09-01	2027-01-20
7748	2	2026-09-01	2027-01-20
7749	1	2026-09-01	2027-01-20
7750	2	2026-09-01	2027-01-20
7751	1	2026-09-01	2027-01-20
7752	2	2026-09-01	2027-01-20
7753	1	2026-09-01	2027-01-20
7754	2	2026-09-01	2027-01-20
7755	1	2026-09-01	2027-01-20
7756	2	2026-09-01	2027-01-20
7757	1	2026-09-01	2027-01-20
7758	2	2026-09-01	2027-01-20
7759	1	2026-09-01	2027-01-20
7760	2	2026-09-01	2027-01-20
7761	1	2026-09-01	2027-01-20
7762	2	2026-09-01	2027-01-20
7763	1	2026-09-01	2027-01-20
7764	2	2026-09-01	2027-01-20
7765	1	2026-09-01	2027-01-20
7766	2	2026-09-01	2027-01-20
7767	1	2026-09-01	2027-01-20
7768	2	2026-09-01	2027-01-20
7769	1	2026-09-01	2027-01-20
7770	2	2026-09-01	2027-01-20
7771	1	2026-09-01	2027-01-20
7772	2	2026-09-01	2027-01-20
7773	1	2026-09-01	2027-01-20
7774	2	2026-09-01	2027-01-20
7775	1	2026-09-01	2027-01-20
7776	2	2026-09-01	2027-01-20
7777	1	2026-09-01	2027-01-20
7778	2	2026-09-01	2027-01-20
7779	1	2026-09-01	2027-01-20
7780	2	2026-09-01	2027-01-20
7781	1	2026-09-01	2027-01-20
7782	2	2026-09-01	2027-01-20
7783	1	2026-09-01	2027-01-20
7784	2	2026-09-01	2027-01-20
7785	1	2026-09-01	2027-01-20
7786	2	2026-09-01	2027-01-20
7787	1	2026-09-01	2027-01-20
7788	2	2026-09-01	2027-01-20
7789	1	2026-09-01	2027-01-20
7790	2	2026-09-01	2027-01-20
7791	1	2026-09-01	2027-01-20
7792	2	2026-09-01	2027-01-20
7793	1	2026-09-01	2027-01-20
7794	2	2026-09-01	2027-01-20
7795	1	2026-09-01	2027-01-20
7796	2	2026-09-01	2027-01-20
7797	1	2026-09-01	2027-01-20
7798	2	2026-09-01	2027-01-20
7799	1	2026-09-01	2027-01-20
7800	2	2026-09-01	2027-01-20
7801	1	2026-09-01	2027-01-20
7802	2	2026-09-01	2027-01-20
7803	1	2026-09-01	2027-01-20
7804	2	2026-09-01	2027-01-20
7805	1	2026-09-01	2027-01-20
7806	2	2026-09-01	2027-01-20
7807	1	2026-09-01	2027-01-20
7808	2	2026-09-01	2027-01-20
7809	1	2026-09-01	2027-01-20
7810	2	2026-09-01	2027-01-20
7811	1	2026-09-01	2027-01-20
7812	2	2026-09-01	2027-01-20
7813	1	2026-09-01	2027-01-20
7814	2	2026-09-01	2027-01-20
7815	1	2026-09-01	2027-01-20
7816	2	2026-09-01	2027-01-20
7817	1	2026-09-01	2027-01-20
7818	2	2026-09-01	2027-01-20
7819	1	2026-09-01	2027-01-20
7820	2	2026-09-01	2027-01-20
7821	1	2026-09-01	2027-01-20
7822	2	2026-09-01	2027-01-20
7823	1	2026-09-01	2027-01-20
7824	2	2026-09-01	2027-01-20
7825	1	2026-09-01	2027-01-20
7826	2	2026-09-01	2027-01-20
7827	1	2026-09-01	2027-01-20
7828	2	2026-09-01	2027-01-20
7829	1	2026-09-01	2027-01-20
7830	2	2026-09-01	2027-01-20
7831	1	2026-09-01	2027-01-20
7832	2	2026-09-01	2027-01-20
7833	1	2026-09-01	2027-01-20
7834	2	2026-09-01	2027-01-20
7835	1	2026-09-01	2027-01-20
7836	2	2026-09-01	2027-01-20
7837	1	2026-09-01	2027-01-20
7838	2	2026-09-01	2027-01-20
7839	1	2026-09-01	2027-01-20
7840	2	2026-09-01	2027-01-20
7841	1	2026-09-01	2027-01-20
7842	2	2026-09-01	2027-01-20
7843	1	2026-09-01	2027-01-20
7844	2	2026-09-01	2027-01-20
7845	1	2026-09-01	2027-01-20
7846	2	2026-09-01	2027-01-20
7847	1	2026-09-01	2027-01-20
7848	2	2026-09-01	2027-01-20
7849	1	2026-09-01	2027-01-20
7850	2	2026-09-01	2027-01-20
7851	1	2026-09-01	2027-01-20
7852	2	2026-09-01	2027-01-20
7853	1	2026-09-01	2027-01-20
7854	2	2026-09-01	2027-01-20
7855	1	2026-09-01	2027-01-20
7856	2	2026-09-01	2027-01-20
7857	1	2026-09-01	2027-01-20
7858	2	2026-09-01	2027-01-20
7859	1	2026-09-01	2027-01-20
7860	2	2026-09-01	2027-01-20
7861	1	2026-09-01	2027-01-20
7862	2	2026-09-01	2027-01-20
7863	1	2026-09-01	2027-01-20
7864	2	2026-09-01	2027-01-20
7865	1	2026-09-01	2027-01-20
7866	2	2026-09-01	2027-01-20
7867	1	2026-09-01	2027-01-20
7868	2	2026-09-01	2027-01-20
7869	1	2026-09-01	2027-01-20
7870	2	2026-09-01	2027-01-20
7871	1	2026-09-01	2027-01-20
7872	2	2026-09-01	2027-01-20
7873	1	2026-09-01	2027-01-20
7874	2	2026-09-01	2027-01-20
7875	1	2026-09-01	2027-01-20
7876	2	2026-09-01	2027-01-20
7877	1	2026-09-01	2027-01-20
7878	2	2026-09-01	2027-01-20
7879	1	2026-09-01	2027-01-20
7880	2	2026-09-01	2027-01-20
7881	1	2026-09-01	2027-01-20
7882	2	2026-09-01	2027-01-20
7883	1	2026-09-01	2027-01-20
7884	2	2026-09-01	2027-01-20
7885	1	2026-09-01	2027-01-20
7886	2	2026-09-01	2027-01-20
7887	1	2026-09-01	2027-01-20
7888	2	2026-09-01	2027-01-20
7889	1	2026-09-01	2027-01-20
7890	2	2026-09-01	2027-01-20
7891	1	2026-09-01	2027-01-20
7892	2	2026-09-01	2027-01-20
7893	1	2026-09-01	2027-01-20
7894	2	2026-09-01	2027-01-20
7895	1	2026-09-01	2027-01-20
7896	2	2026-09-01	2027-01-20
7897	1	2026-09-01	2027-01-20
7898	2	2026-09-01	2027-01-20
7899	1	2026-09-01	2027-01-20
7900	2	2026-09-01	2027-01-20
7901	1	2026-09-01	2027-01-20
7902	2	2026-09-01	2027-01-20
7903	1	2026-09-01	2027-01-20
7904	2	2026-09-01	2027-01-20
7905	1	2026-09-01	2027-01-20
7906	2	2026-09-01	2027-01-20
7907	1	2026-09-01	2027-01-20
7908	2	2026-09-01	2027-01-20
7909	1	2026-09-01	2027-01-20
7910	2	2026-09-01	2027-01-20
7911	1	2026-09-01	2027-01-20
7912	2	2026-09-01	2027-01-20
7913	1	2026-09-01	2027-01-20
7914	2	2026-09-01	2027-01-20
7915	1	2026-09-01	2027-01-20
7916	2	2026-09-01	2027-01-20
7917	1	2026-09-01	2027-01-20
7918	2	2026-09-01	2027-01-20
7919	1	2026-09-01	2027-01-20
7920	2	2026-09-01	2027-01-20
7921	1	2026-09-01	2027-01-20
7922	2	2026-09-01	2027-01-20
7923	1	2026-09-01	2027-01-20
7924	2	2026-09-01	2027-01-20
7925	1	2026-09-01	2027-01-20
7926	2	2026-09-01	2027-01-20
7927	1	2026-09-01	2027-01-20
7928	2	2026-09-01	2027-01-20
7929	1	2026-09-01	2027-01-20
7930	2	2026-09-01	2027-01-20
7931	1	2026-09-01	2027-01-20
7932	2	2026-09-01	2027-01-20
7933	1	2026-09-01	2027-01-20
7934	2	2026-09-01	2027-01-20
7935	1	2026-09-01	2027-01-20
7936	2	2026-09-01	2027-01-20
7937	1	2026-09-01	2027-01-20
7938	2	2026-09-01	2027-01-20
7939	1	2026-09-01	2027-01-20
7940	2	2026-09-01	2027-01-20
7941	1	2026-09-01	2027-01-20
7942	2	2026-09-01	2027-01-20
7943	1	2026-09-01	2027-01-20
7944	2	2026-09-01	2027-01-20
7945	1	2026-09-01	2027-01-20
7946	2	2026-09-01	2027-01-20
7947	1	2026-09-01	2027-01-20
7948	2	2026-09-01	2027-01-20
7949	1	2026-09-01	2027-01-20
7950	2	2026-09-01	2027-01-20
7951	1	2026-09-01	2027-01-20
7952	2	2026-09-01	2027-01-20
7953	1	2026-09-01	2027-01-20
7954	2	2026-09-01	2027-01-20
7955	1	2026-09-01	2027-01-20
7956	2	2026-09-01	2027-01-20
7957	1	2026-09-01	2027-01-20
7958	2	2026-09-01	2027-01-20
7959	1	2026-09-01	2027-01-20
7960	2	2026-09-01	2027-01-20
7961	1	2026-09-01	2027-01-20
7962	2	2026-09-01	2027-01-20
7963	1	2026-09-01	2027-01-20
7964	2	2026-09-01	2027-01-20
7965	1	2026-09-01	2027-01-20
7966	2	2026-09-01	2027-01-20
7967	1	2026-09-01	2027-01-20
7968	2	2026-09-01	2027-01-20
7969	1	2026-09-01	2027-01-20
7970	2	2026-09-01	2027-01-20
7971	1	2026-09-01	2027-01-20
7972	2	2026-09-01	2027-01-20
7973	1	2026-09-01	2027-01-20
7974	2	2026-09-01	2027-01-20
7975	1	2026-09-01	2027-01-20
7976	2	2026-09-01	2027-01-20
7977	1	2026-09-01	2027-01-20
7978	2	2026-09-01	2027-01-20
7979	1	2026-09-01	2027-01-20
7980	2	2026-09-01	2027-01-20
7981	1	2026-09-01	2027-01-20
7982	2	2026-09-01	2027-01-20
7983	1	2026-09-01	2027-01-20
7984	2	2026-09-01	2027-01-20
7985	1	2026-09-01	2027-01-20
7986	2	2026-09-01	2027-01-20
7987	1	2026-09-01	2027-01-20
7988	2	2026-09-01	2027-01-20
7989	1	2026-09-01	2027-01-20
7990	2	2026-09-01	2027-01-20
7991	1	2026-09-01	2027-01-20
7992	2	2026-09-01	2027-01-20
7993	1	2026-09-01	2027-01-20
7994	2	2026-09-01	2027-01-20
7995	1	2026-09-01	2027-01-20
7996	2	2026-09-01	2027-01-20
7997	1	2026-09-01	2027-01-20
7998	2	2026-09-01	2027-01-20
7999	1	2026-09-01	2027-01-20
8000	2	2026-09-01	2027-01-20
8001	1	2026-09-01	2027-01-20
8002	2	2026-09-01	2027-01-20
8003	1	2026-09-01	2027-01-20
8004	2	2026-09-01	2027-01-20
8005	1	2026-09-01	2027-01-20
8006	2	2026-09-01	2027-01-20
8007	1	2026-09-01	2027-01-20
8008	2	2026-09-01	2027-01-20
8009	1	2026-09-01	2027-01-20
8010	2	2026-09-01	2027-01-20
8011	1	2026-09-01	2027-01-20
8012	2	2026-09-01	2027-01-20
8013	1	2026-09-01	2027-01-20
8014	2	2026-09-01	2027-01-20
8015	1	2026-09-01	2027-01-20
8016	2	2026-09-01	2027-01-20
8017	1	2026-09-01	2027-01-20
8018	2	2026-09-01	2027-01-20
8019	1	2026-09-01	2027-01-20
8020	2	2026-09-01	2027-01-20
8021	1	2026-09-01	2027-01-20
8022	2	2026-09-01	2027-01-20
8023	1	2026-09-01	2027-01-20
8024	2	2026-09-01	2027-01-20
8025	1	2026-09-01	2027-01-20
8026	2	2026-09-01	2027-01-20
8027	1	2026-09-01	2027-01-20
8028	2	2026-09-01	2027-01-20
8029	1	2026-09-01	2027-01-20
8030	2	2026-09-01	2027-01-20
8031	1	2026-09-01	2027-01-20
8032	2	2026-09-01	2027-01-20
8033	1	2026-09-01	2027-01-20
8034	2	2026-09-01	2027-01-20
8035	1	2026-09-01	2027-01-20
8036	2	2026-09-01	2027-01-20
8037	1	2026-09-01	2027-01-20
8038	2	2026-09-01	2027-01-20
8039	1	2026-09-01	2027-01-20
8040	2	2026-09-01	2027-01-20
8041	1	2026-09-01	2027-01-20
8042	2	2026-09-01	2027-01-20
8043	1	2026-09-01	2027-01-20
8044	2	2026-09-01	2027-01-20
8045	1	2026-09-01	2027-01-20
8046	2	2026-09-01	2027-01-20
8047	1	2026-09-01	2027-01-20
8048	2	2026-09-01	2027-01-20
8049	1	2026-09-01	2027-01-20
8050	2	2026-09-01	2027-01-20
8051	1	2026-09-01	2027-01-20
8052	2	2026-09-01	2027-01-20
8053	1	2026-09-01	2027-01-20
8054	2	2026-09-01	2027-01-20
8055	1	2026-09-01	2027-01-20
8056	2	2026-09-01	2027-01-20
8057	1	2026-09-01	2027-01-20
8058	2	2026-09-01	2027-01-20
8059	1	2026-09-01	2027-01-20
8060	2	2026-09-01	2027-01-20
8061	1	2026-09-01	2027-01-20
8062	2	2026-09-01	2027-01-20
8063	1	2026-09-01	2027-01-20
8064	2	2026-09-01	2027-01-20
8065	1	2026-09-01	2027-01-20
8066	2	2026-09-01	2027-01-20
8067	1	2026-09-01	2027-01-20
8068	2	2026-09-01	2027-01-20
8069	1	2026-09-01	2027-01-20
8070	2	2026-09-01	2027-01-20
8071	1	2026-09-01	2027-01-20
8072	2	2026-09-01	2027-01-20
8073	1	2026-09-01	2027-01-20
8074	2	2026-09-01	2027-01-20
8075	1	2026-09-01	2027-01-20
8076	2	2026-09-01	2027-01-20
8077	1	2026-09-01	2027-01-20
8078	2	2026-09-01	2027-01-20
8079	1	2026-09-01	2027-01-20
8080	2	2026-09-01	2027-01-20
8081	1	2026-09-01	2027-01-20
8082	2	2026-09-01	2027-01-20
8083	1	2026-09-01	2027-01-20
8084	2	2026-09-01	2027-01-20
8085	1	2026-09-01	2027-01-20
8086	2	2026-09-01	2027-01-20
8087	1	2026-09-01	2027-01-20
8088	2	2026-09-01	2027-01-20
8089	1	2026-09-01	2027-01-20
8090	2	2026-09-01	2027-01-20
8091	1	2026-09-01	2027-01-20
8092	2	2026-09-01	2027-01-20
8093	1	2026-09-01	2027-01-20
8094	2	2026-09-01	2027-01-20
8095	1	2026-09-01	2027-01-20
8096	2	2026-09-01	2027-01-20
8097	1	2026-09-01	2027-01-20
8098	2	2026-09-01	2027-01-20
8099	1	2026-09-01	2027-01-20
8100	2	2026-09-01	2027-01-20
8101	1	2026-09-01	2027-01-20
8102	2	2026-09-01	2027-01-20
8103	1	2026-09-01	2027-01-20
8104	2	2026-09-01	2027-01-20
8105	1	2026-09-01	2027-01-20
8106	2	2026-09-01	2027-01-20
8107	1	2026-09-01	2027-01-20
8108	2	2026-09-01	2027-01-20
8109	1	2026-09-01	2027-01-20
8110	2	2026-09-01	2027-01-20
8111	1	2026-09-01	2027-01-20
8112	2	2026-09-01	2027-01-20
8113	1	2026-09-01	2027-01-20
8114	2	2026-09-01	2027-01-20
8115	1	2026-09-01	2027-01-20
8116	2	2026-09-01	2027-01-20
8117	1	2026-09-01	2027-01-20
8118	2	2026-09-01	2027-01-20
8119	1	2026-09-01	2027-01-20
8120	2	2026-09-01	2027-01-20
8121	1	2026-09-01	2027-01-20
8122	2	2026-09-01	2027-01-20
8123	1	2026-09-01	2027-01-20
8124	2	2026-09-01	2027-01-20
8125	1	2026-09-01	2027-01-20
8126	2	2026-09-01	2027-01-20
8127	1	2026-09-01	2027-01-20
8128	2	2026-09-01	2027-01-20
8129	1	2026-09-01	2027-01-20
8130	2	2026-09-01	2027-01-20
8131	1	2026-09-01	2027-01-20
8132	2	2026-09-01	2027-01-20
8133	1	2026-09-01	2027-01-20
8134	2	2026-09-01	2027-01-20
8135	1	2026-09-01	2027-01-20
8136	2	2026-09-01	2027-01-20
8137	1	2026-09-01	2027-01-20
8138	2	2026-09-01	2027-01-20
8139	1	2026-09-01	2027-01-20
8140	2	2026-09-01	2027-01-20
8141	1	2026-09-01	2027-01-20
8142	2	2026-09-01	2027-01-20
8143	1	2026-09-01	2027-01-20
8144	2	2026-09-01	2027-01-20
8145	1	2026-09-01	2027-01-20
8146	2	2026-09-01	2027-01-20
8147	1	2026-09-01	2027-01-20
8148	2	2026-09-01	2027-01-20
8149	1	2026-09-01	2027-01-20
8150	2	2026-09-01	2027-01-20
8151	1	2026-09-01	2027-01-20
8152	2	2026-09-01	2027-01-20
8153	1	2026-09-01	2027-01-20
8154	2	2026-09-01	2027-01-20
8155	1	2026-09-01	2027-01-20
8156	2	2026-09-01	2027-01-20
8157	1	2026-09-01	2027-01-20
8158	2	2026-09-01	2027-01-20
8159	1	2026-09-01	2027-01-20
8160	2	2026-09-01	2027-01-20
8161	1	2026-09-01	2027-01-20
8162	2	2026-09-01	2027-01-20
8163	1	2026-09-01	2027-01-20
8164	2	2026-09-01	2027-01-20
8165	1	2026-09-01	2027-01-20
8166	2	2026-09-01	2027-01-20
8167	1	2026-09-01	2027-01-20
8168	2	2026-09-01	2027-01-20
8169	1	2026-09-01	2027-01-20
8170	2	2026-09-01	2027-01-20
8171	1	2026-09-01	2027-01-20
8172	2	2026-09-01	2027-01-20
8173	1	2026-09-01	2027-01-20
8174	2	2026-09-01	2027-01-20
8175	1	2026-09-01	2027-01-20
8176	2	2026-09-01	2027-01-20
8177	1	2026-09-01	2027-01-20
8178	2	2026-09-01	2027-01-20
8179	1	2026-09-01	2027-01-20
8180	2	2026-09-01	2027-01-20
8181	1	2026-09-01	2027-01-20
8182	2	2026-09-01	2027-01-20
8183	1	2026-09-01	2027-01-20
8184	2	2026-09-01	2027-01-20
8185	1	2026-09-01	2027-01-20
8186	2	2026-09-01	2027-01-20
8187	1	2026-09-01	2027-01-20
8188	2	2026-09-01	2027-01-20
8189	1	2026-09-01	2027-01-20
8190	2	2026-09-01	2027-01-20
8191	1	2026-09-01	2027-01-20
8192	2	2026-09-01	2027-01-20
8193	1	2026-09-01	2027-01-20
8194	2	2026-09-01	2027-01-20
8195	1	2026-09-01	2027-01-20
8196	2	2026-09-01	2027-01-20
8197	1	2026-09-01	2027-01-20
8198	2	2026-09-01	2027-01-20
8199	1	2026-09-01	2027-01-20
8200	2	2026-09-01	2027-01-20
8201	1	2026-09-01	2027-01-20
8202	2	2026-09-01	2027-01-20
8203	1	2026-09-01	2027-01-20
8204	2	2026-09-01	2027-01-20
8205	1	2026-09-01	2027-01-20
8206	2	2026-09-01	2027-01-20
8207	1	2026-09-01	2027-01-20
8208	2	2026-09-01	2027-01-20
8209	1	2026-09-01	2027-01-20
8210	2	2026-09-01	2027-01-20
8211	1	2026-09-01	2027-01-20
8212	2	2026-09-01	2027-01-20
8213	1	2026-09-01	2027-01-20
8214	2	2026-09-01	2027-01-20
8215	1	2026-09-01	2027-01-20
8216	2	2026-09-01	2027-01-20
8217	1	2026-09-01	2027-01-20
8218	2	2026-09-01	2027-01-20
8219	1	2026-09-01	2027-01-20
8220	2	2026-09-01	2027-01-20
8221	1	2026-09-01	2027-01-20
8222	2	2026-09-01	2027-01-20
8223	1	2026-09-01	2027-01-20
8224	2	2026-09-01	2027-01-20
8225	1	2026-09-01	2027-01-20
8226	2	2026-09-01	2027-01-20
8227	1	2026-09-01	2027-01-20
8228	2	2026-09-01	2027-01-20
8229	1	2026-09-01	2027-01-20
8230	2	2026-09-01	2027-01-20
8231	1	2026-09-01	2027-01-20
8232	2	2026-09-01	2027-01-20
8233	1	2026-09-01	2027-01-20
8234	2	2026-09-01	2027-01-20
8235	1	2026-09-01	2027-01-20
8236	2	2026-09-01	2027-01-20
8237	1	2026-09-01	2027-01-20
8238	2	2026-09-01	2027-01-20
8239	1	2026-09-01	2027-01-20
8240	2	2026-09-01	2027-01-20
8241	1	2026-09-01	2027-01-20
8242	2	2026-09-01	2027-01-20
8243	1	2026-09-01	2027-01-20
8244	2	2026-09-01	2027-01-20
8245	1	2026-09-01	2027-01-20
8246	2	2026-09-01	2027-01-20
8247	1	2026-09-01	2027-01-20
8248	2	2026-09-01	2027-01-20
8249	1	2026-09-01	2027-01-20
8250	2	2026-09-01	2027-01-20
8251	1	2026-09-01	2027-01-20
8252	2	2026-09-01	2027-01-20
8253	1	2026-09-01	2027-01-20
8254	2	2026-09-01	2027-01-20
8255	1	2026-09-01	2027-01-20
8256	2	2026-09-01	2027-01-20
8257	1	2026-09-01	2027-01-20
8258	2	2026-09-01	2027-01-20
8259	1	2026-09-01	2027-01-20
8260	2	2026-09-01	2027-01-20
8261	1	2026-09-01	2027-01-20
8262	2	2026-09-01	2027-01-20
8263	1	2026-09-01	2027-01-20
8264	2	2026-09-01	2027-01-20
8265	1	2026-09-01	2027-01-20
8266	2	2026-09-01	2027-01-20
8267	1	2026-09-01	2027-01-20
8268	2	2026-09-01	2027-01-20
8269	1	2026-09-01	2027-01-20
8270	2	2026-09-01	2027-01-20
8271	1	2026-09-01	2027-01-20
8272	2	2026-09-01	2027-01-20
8273	1	2026-09-01	2027-01-20
8274	2	2026-09-01	2027-01-20
8275	1	2026-09-01	2027-01-20
8276	2	2026-09-01	2027-01-20
8277	1	2026-09-01	2027-01-20
8278	2	2026-09-01	2027-01-20
8279	1	2026-09-01	2027-01-20
8280	2	2026-09-01	2027-01-20
8281	1	2026-09-01	2027-01-20
8282	2	2026-09-01	2027-01-20
8283	1	2026-09-01	2027-01-20
8284	2	2026-09-01	2027-01-20
8285	1	2026-09-01	2027-01-20
8286	2	2026-09-01	2027-01-20
8287	1	2026-09-01	2027-01-20
8288	2	2026-09-01	2027-01-20
8289	1	2026-09-01	2027-01-20
8290	2	2026-09-01	2027-01-20
8291	1	2026-09-01	2027-01-20
8292	2	2026-09-01	2027-01-20
8293	1	2026-09-01	2027-01-20
8294	2	2026-09-01	2027-01-20
8295	1	2026-09-01	2027-01-20
8296	2	2026-09-01	2027-01-20
8297	1	2026-09-01	2027-01-20
8298	2	2026-09-01	2027-01-20
8299	1	2026-09-01	2027-01-20
8300	2	2026-09-01	2027-01-20
8301	1	2026-09-01	2027-01-20
8302	2	2026-09-01	2027-01-20
8303	1	2026-09-01	2027-01-20
8304	2	2026-09-01	2027-01-20
8305	1	2026-09-01	2027-01-20
8306	2	2026-09-01	2027-01-20
8307	1	2026-09-01	2027-01-20
8308	2	2026-09-01	2027-01-20
8309	1	2026-09-01	2027-01-20
8310	2	2026-09-01	2027-01-20
8311	1	2026-09-01	2027-01-20
8312	2	2026-09-01	2027-01-20
8313	1	2026-09-01	2027-01-20
8314	2	2026-09-01	2027-01-20
8315	1	2026-09-01	2027-01-20
8316	2	2026-09-01	2027-01-20
8317	1	2026-09-01	2027-01-20
8318	2	2026-09-01	2027-01-20
8319	1	2026-09-01	2027-01-20
8320	2	2026-09-01	2027-01-20
8321	1	2026-09-01	2027-01-20
8322	2	2026-09-01	2027-01-20
8323	1	2026-09-01	2027-01-20
8324	2	2026-09-01	2027-01-20
8325	1	2026-09-01	2027-01-20
8326	2	2026-09-01	2027-01-20
8327	1	2026-09-01	2027-01-20
8328	2	2026-09-01	2027-01-20
8329	1	2026-09-01	2027-01-20
8330	2	2026-09-01	2027-01-20
8331	1	2026-09-01	2027-01-20
8332	2	2026-09-01	2027-01-20
8333	1	2026-09-01	2027-01-20
8334	2	2026-09-01	2027-01-20
8335	1	2026-09-01	2027-01-20
8336	2	2026-09-01	2027-01-20
8337	1	2026-09-01	2027-01-20
8338	2	2026-09-01	2027-01-20
8339	1	2026-09-01	2027-01-20
8340	2	2026-09-01	2027-01-20
8341	1	2026-09-01	2027-01-20
8342	2	2026-09-01	2027-01-20
8343	1	2026-09-01	2027-01-20
8344	2	2026-09-01	2027-01-20
8345	1	2026-09-01	2027-01-20
8346	2	2026-09-01	2027-01-20
8347	1	2026-09-01	2027-01-20
8348	2	2026-09-01	2027-01-20
8349	1	2026-09-01	2027-01-20
8350	2	2026-09-01	2027-01-20
8351	1	2026-09-01	2027-01-20
8352	2	2026-09-01	2027-01-20
8353	1	2026-09-01	2027-01-20
8354	2	2026-09-01	2027-01-20
8355	1	2026-09-01	2027-01-20
8356	2	2026-09-01	2027-01-20
8357	1	2026-09-01	2027-01-20
8358	2	2026-09-01	2027-01-20
8359	1	2026-09-01	2027-01-20
8360	2	2026-09-01	2027-01-20
8361	1	2026-09-01	2027-01-20
8362	2	2026-09-01	2027-01-20
8363	1	2026-09-01	2027-01-20
8364	2	2026-09-01	2027-01-20
8365	1	2026-09-01	2027-01-20
8366	2	2026-09-01	2027-01-20
8367	1	2026-09-01	2027-01-20
8368	2	2026-09-01	2027-01-20
8369	1	2026-09-01	2027-01-20
8370	2	2026-09-01	2027-01-20
8371	1	2026-09-01	2027-01-20
8372	2	2026-09-01	2027-01-20
8373	1	2026-09-01	2027-01-20
8374	2	2026-09-01	2027-01-20
8375	1	2026-09-01	2027-01-20
8376	2	2026-09-01	2027-01-20
8377	1	2026-09-01	2027-01-20
8378	2	2026-09-01	2027-01-20
8379	1	2026-09-01	2027-01-20
8380	2	2026-09-01	2027-01-20
8381	1	2026-09-01	2027-01-20
8382	2	2026-09-01	2027-01-20
8383	1	2026-09-01	2027-01-20
8384	2	2026-09-01	2027-01-20
8385	1	2026-09-01	2027-01-20
8386	2	2026-09-01	2027-01-20
8387	1	2026-09-01	2027-01-20
8388	2	2026-09-01	2027-01-20
8389	1	2026-09-01	2027-01-20
8390	2	2026-09-01	2027-01-20
8391	1	2026-09-01	2027-01-20
8392	2	2026-09-01	2027-01-20
8393	1	2026-09-01	2027-01-20
8394	2	2026-09-01	2027-01-20
8395	1	2026-09-01	2027-01-20
8396	2	2026-09-01	2027-01-20
8397	1	2026-09-01	2027-01-20
8398	2	2026-09-01	2027-01-20
8399	1	2026-09-01	2027-01-20
8400	2	2026-09-01	2027-01-20
8401	1	2026-09-01	2027-01-20
8402	2	2026-09-01	2027-01-20
8403	1	2026-09-01	2027-01-20
8404	2	2026-09-01	2027-01-20
8405	1	2026-09-01	2027-01-20
8406	2	2026-09-01	2027-01-20
8407	1	2026-09-01	2027-01-20
8408	2	2026-09-01	2027-01-20
8409	1	2026-09-01	2027-01-20
8410	2	2026-09-01	2027-01-20
8411	1	2026-09-01	2027-01-20
8412	2	2026-09-01	2027-01-20
8413	1	2026-09-01	2027-01-20
8414	2	2026-09-01	2027-01-20
8415	1	2026-09-01	2027-01-20
8416	2	2026-09-01	2027-01-20
8417	1	2026-09-01	2027-01-20
8418	2	2026-09-01	2027-01-20
8419	1	2026-09-01	2027-01-20
8420	2	2026-09-01	2027-01-20
8421	1	2026-09-01	2027-01-20
8422	2	2026-09-01	2027-01-20
8423	1	2026-09-01	2027-01-20
8424	2	2026-09-01	2027-01-20
8425	1	2026-09-01	2027-01-20
8426	2	2026-09-01	2027-01-20
8427	1	2026-09-01	2027-01-20
8428	2	2026-09-01	2027-01-20
8429	1	2026-09-01	2027-01-20
8430	2	2026-09-01	2027-01-20
8431	1	2026-09-01	2027-01-20
8432	2	2026-09-01	2027-01-20
8433	1	2026-09-01	2027-01-20
8434	2	2026-09-01	2027-01-20
8435	1	2026-09-01	2027-01-20
8436	2	2026-09-01	2027-01-20
8437	1	2026-09-01	2027-01-20
8438	2	2026-09-01	2027-01-20
8439	1	2026-09-01	2027-01-20
8440	2	2026-09-01	2027-01-20
8441	1	2026-09-01	2027-01-20
8442	2	2026-09-01	2027-01-20
8443	1	2026-09-01	2027-01-20
8444	2	2026-09-01	2027-01-20
8445	1	2026-09-01	2027-01-20
8446	2	2026-09-01	2027-01-20
8447	1	2026-09-01	2027-01-20
8448	2	2026-09-01	2027-01-20
8449	1	2026-09-01	2027-01-20
8450	2	2026-09-01	2027-01-20
8451	1	2026-09-01	2027-01-20
8452	2	2026-09-01	2027-01-20
8453	1	2026-09-01	2027-01-20
8454	2	2026-09-01	2027-01-20
8455	1	2026-09-01	2027-01-20
8456	2	2026-09-01	2027-01-20
8457	1	2026-09-01	2027-01-20
8458	2	2026-09-01	2027-01-20
8459	1	2026-09-01	2027-01-20
8460	2	2026-09-01	2027-01-20
8461	1	2026-09-01	2027-01-20
8462	2	2026-09-01	2027-01-20
8463	1	2026-09-01	2027-01-20
8464	2	2026-09-01	2027-01-20
8465	1	2026-09-01	2027-01-20
8466	2	2026-09-01	2027-01-20
8467	1	2026-09-01	2027-01-20
8468	2	2026-09-01	2027-01-20
8469	1	2026-09-01	2027-01-20
8470	2	2026-09-01	2027-01-20
8471	1	2026-09-01	2027-01-20
8472	2	2026-09-01	2027-01-20
8473	1	2026-09-01	2027-01-20
8474	2	2026-09-01	2027-01-20
8475	1	2026-09-01	2027-01-20
8476	2	2026-09-01	2027-01-20
8477	1	2026-09-01	2027-01-20
8478	2	2026-09-01	2027-01-20
8479	1	2026-09-01	2027-01-20
8480	2	2026-09-01	2027-01-20
8481	1	2026-09-01	2027-01-20
8482	2	2026-09-01	2027-01-20
8483	1	2026-09-01	2027-01-20
8484	2	2026-09-01	2027-01-20
8485	1	2026-09-01	2027-01-20
8486	2	2026-09-01	2027-01-20
8487	1	2026-09-01	2027-01-20
8488	2	2026-09-01	2027-01-20
8489	1	2026-09-01	2027-01-20
8490	2	2026-09-01	2027-01-20
8491	1	2026-09-01	2027-01-20
8492	2	2026-09-01	2027-01-20
8493	1	2026-09-01	2027-01-20
8494	2	2026-09-01	2027-01-20
8495	1	2026-09-01	2027-01-20
8496	2	2026-09-01	2027-01-20
8497	1	2026-09-01	2027-01-20
8498	2	2026-09-01	2027-01-20
8499	1	2026-09-01	2027-01-20
8500	2	2026-09-01	2027-01-20
8501	1	2026-09-01	2027-01-20
8502	2	2026-09-01	2027-01-20
8503	1	2026-09-01	2027-01-20
8504	2	2026-09-01	2027-01-20
8505	1	2026-09-01	2027-01-20
8506	2	2026-09-01	2027-01-20
8507	1	2026-09-01	2027-01-20
8508	2	2026-09-01	2027-01-20
8509	1	2026-09-01	2027-01-20
8510	2	2026-09-01	2027-01-20
8511	1	2026-09-01	2027-01-20
8512	2	2026-09-01	2027-01-20
8513	1	2026-09-01	2027-01-20
8514	2	2026-09-01	2027-01-20
8515	1	2026-09-01	2027-01-20
8516	2	2026-09-01	2027-01-20
8517	1	2026-09-01	2027-01-20
8518	2	2026-09-01	2027-01-20
8519	1	2026-09-01	2027-01-20
8520	2	2026-09-01	2027-01-20
8521	1	2026-09-01	2027-01-20
8522	2	2026-09-01	2027-01-20
8523	1	2026-09-01	2027-01-20
8524	2	2026-09-01	2027-01-20
8525	1	2026-09-01	2027-01-20
8526	2	2026-09-01	2027-01-20
8527	1	2026-09-01	2027-01-20
8528	2	2026-09-01	2027-01-20
8529	1	2026-09-01	2027-01-20
8530	2	2026-09-01	2027-01-20
8531	1	2026-09-01	2027-01-20
8532	2	2026-09-01	2027-01-20
8533	1	2026-09-01	2027-01-20
8534	2	2026-09-01	2027-01-20
8535	1	2026-09-01	2027-01-20
8536	2	2026-09-01	2027-01-20
8537	1	2026-09-01	2027-01-20
8538	2	2026-09-01	2027-01-20
8539	1	2026-09-01	2027-01-20
8540	2	2026-09-01	2027-01-20
8541	1	2026-09-01	2027-01-20
8542	2	2026-09-01	2027-01-20
8543	1	2026-09-01	2027-01-20
8544	2	2026-09-01	2027-01-20
8545	1	2026-09-01	2027-01-20
8546	2	2026-09-01	2027-01-20
8547	1	2026-09-01	2027-01-20
8548	2	2026-09-01	2027-01-20
8549	1	2026-09-01	2027-01-20
8550	2	2026-09-01	2027-01-20
8551	1	2026-09-01	2027-01-20
8552	2	2026-09-01	2027-01-20
8553	1	2026-09-01	2027-01-20
8554	2	2026-09-01	2027-01-20
8555	1	2026-09-01	2027-01-20
8556	2	2026-09-01	2027-01-20
8557	1	2026-09-01	2027-01-20
8558	2	2026-09-01	2027-01-20
8559	1	2026-09-01	2027-01-20
8560	2	2026-09-01	2027-01-20
8561	1	2026-09-01	2027-01-20
8562	2	2026-09-01	2027-01-20
8563	1	2026-09-01	2027-01-20
8564	2	2026-09-01	2027-01-20
8565	1	2026-09-01	2027-01-20
8566	2	2026-09-01	2027-01-20
8567	1	2026-09-01	2027-01-20
8568	2	2026-09-01	2027-01-20
8569	1	2026-09-01	2027-01-20
8570	2	2026-09-01	2027-01-20
8571	1	2026-09-01	2027-01-20
8572	2	2026-09-01	2027-01-20
8573	1	2026-09-01	2027-01-20
8574	2	2026-09-01	2027-01-20
8575	1	2026-09-01	2027-01-20
8576	2	2026-09-01	2027-01-20
8577	1	2026-09-01	2027-01-20
8578	2	2026-09-01	2027-01-20
8579	1	2026-09-01	2027-01-20
8580	2	2026-09-01	2027-01-20
8581	1	2026-09-01	2027-01-20
8582	2	2026-09-01	2027-01-20
8583	1	2026-09-01	2027-01-20
8584	2	2026-09-01	2027-01-20
8585	1	2026-09-01	2027-01-20
8586	2	2026-09-01	2027-01-20
8587	1	2026-09-01	2027-01-20
8588	2	2026-09-01	2027-01-20
8589	1	2026-09-01	2027-01-20
8590	2	2026-09-01	2027-01-20
8591	1	2026-09-01	2027-01-20
8592	2	2026-09-01	2027-01-20
8593	1	2026-09-01	2027-01-20
8594	2	2026-09-01	2027-01-20
8595	1	2026-09-01	2027-01-20
8596	2	2026-09-01	2027-01-20
8597	1	2026-09-01	2027-01-20
8598	2	2026-09-01	2027-01-20
8599	1	2026-09-01	2027-01-20
8600	2	2026-09-01	2027-01-20
8601	1	2026-09-01	2027-01-20
8602	2	2026-09-01	2027-01-20
8603	1	2026-09-01	2027-01-20
8604	2	2026-09-01	2027-01-20
8605	1	2026-09-01	2027-01-20
8606	2	2026-09-01	2027-01-20
8607	1	2026-09-01	2027-01-20
8608	2	2026-09-01	2027-01-20
8609	1	2026-09-01	2027-01-20
8610	2	2026-09-01	2027-01-20
8611	1	2026-09-01	2027-01-20
8612	2	2026-09-01	2027-01-20
8613	1	2026-09-01	2027-01-20
8614	2	2026-09-01	2027-01-20
8615	1	2026-09-01	2027-01-20
8616	2	2026-09-01	2027-01-20
8617	1	2026-09-01	2027-01-20
8618	2	2026-09-01	2027-01-20
8619	1	2026-09-01	2027-01-20
8620	2	2026-09-01	2027-01-20
8621	1	2026-09-01	2027-01-20
8622	2	2026-09-01	2027-01-20
8623	1	2026-09-01	2027-01-20
8624	2	2026-09-01	2027-01-20
8625	1	2026-09-01	2027-01-20
8626	2	2026-09-01	2027-01-20
8627	1	2026-09-01	2027-01-20
8628	2	2026-09-01	2027-01-20
8629	1	2026-09-01	2027-01-20
8630	2	2026-09-01	2027-01-20
8631	1	2026-09-01	2027-01-20
8632	2	2026-09-01	2027-01-20
8633	1	2026-09-01	2027-01-20
8634	2	2026-09-01	2027-01-20
8635	1	2026-09-01	2027-01-20
8636	2	2026-09-01	2027-01-20
8637	1	2026-09-01	2027-01-20
8638	2	2026-09-01	2027-01-20
8639	1	2026-09-01	2027-01-20
8640	2	2026-09-01	2027-01-20
8641	1	2026-09-01	2027-01-20
8642	2	2026-09-01	2027-01-20
8643	1	2026-09-01	2027-01-20
8644	2	2026-09-01	2027-01-20
8645	1	2026-09-01	2027-01-20
8646	2	2026-09-01	2027-01-20
8647	1	2026-09-01	2027-01-20
8648	2	2026-09-01	2027-01-20
8649	1	2026-09-01	2027-01-20
8650	2	2026-09-01	2027-01-20
8651	1	2026-09-01	2027-01-20
8652	2	2026-09-01	2027-01-20
8653	1	2026-09-01	2027-01-20
8654	2	2026-09-01	2027-01-20
8655	1	2026-09-01	2027-01-20
8656	2	2026-09-01	2027-01-20
8657	1	2026-09-01	2027-01-20
8658	2	2026-09-01	2027-01-20
8659	1	2026-09-01	2027-01-20
8660	2	2026-09-01	2027-01-20
8661	1	2026-09-01	2027-01-20
8662	2	2026-09-01	2027-01-20
8663	1	2026-09-01	2027-01-20
8664	2	2026-09-01	2027-01-20
8665	1	2026-09-01	2027-01-20
8666	2	2026-09-01	2027-01-20
8667	1	2026-09-01	2027-01-20
8668	2	2026-09-01	2027-01-20
8669	1	2026-09-01	2027-01-20
8670	2	2026-09-01	2027-01-20
8671	1	2026-09-01	2027-01-20
8672	2	2026-09-01	2027-01-20
8673	1	2026-09-01	2027-01-20
8674	2	2026-09-01	2027-01-20
8675	1	2026-09-01	2027-01-20
8676	2	2026-09-01	2027-01-20
8677	1	2026-09-01	2027-01-20
8678	2	2026-09-01	2027-01-20
8679	1	2026-09-01	2027-01-20
8680	2	2026-09-01	2027-01-20
8681	1	2026-09-01	2027-01-20
8682	2	2026-09-01	2027-01-20
8683	1	2026-09-01	2027-01-20
8684	2	2026-09-01	2027-01-20
8685	1	2026-09-01	2027-01-20
8686	2	2026-09-01	2027-01-20
8687	1	2026-09-01	2027-01-20
8688	2	2026-09-01	2027-01-20
8689	1	2026-09-01	2027-01-20
8690	2	2026-09-01	2027-01-20
8691	1	2026-09-01	2027-01-20
8692	2	2026-09-01	2027-01-20
8693	1	2026-09-01	2027-01-20
8694	2	2026-09-01	2027-01-20
8695	1	2026-09-01	2027-01-20
8696	2	2026-09-01	2027-01-20
8697	1	2026-09-01	2027-01-20
8698	2	2026-09-01	2027-01-20
8699	1	2026-09-01	2027-01-20
8700	2	2026-09-01	2027-01-20
8701	1	2026-09-01	2027-01-20
8702	2	2026-09-01	2027-01-20
8703	1	2026-09-01	2027-01-20
8704	2	2026-09-01	2027-01-20
8705	1	2026-09-01	2027-01-20
8706	2	2026-09-01	2027-01-20
8707	1	2026-09-01	2027-01-20
8708	2	2026-09-01	2027-01-20
8709	1	2026-09-01	2027-01-20
8710	2	2026-09-01	2027-01-20
8711	1	2026-09-01	2027-01-20
8712	2	2026-09-01	2027-01-20
8713	1	2026-09-01	2027-01-20
8714	2	2026-09-01	2027-01-20
8715	1	2026-09-01	2027-01-20
8716	2	2026-09-01	2027-01-20
8717	1	2026-09-01	2027-01-20
8718	2	2026-09-01	2027-01-20
8719	1	2026-09-01	2027-01-20
8720	2	2026-09-01	2027-01-20
8721	1	2026-09-01	2027-01-20
8722	2	2026-09-01	2027-01-20
8723	1	2026-09-01	2027-01-20
8724	2	2026-09-01	2027-01-20
8725	1	2026-09-01	2027-01-20
8726	2	2026-09-01	2027-01-20
8727	1	2026-09-01	2027-01-20
8728	2	2026-09-01	2027-01-20
8729	1	2026-09-01	2027-01-20
8730	2	2026-09-01	2027-01-20
8731	1	2026-09-01	2027-01-20
8732	2	2026-09-01	2027-01-20
8733	1	2026-09-01	2027-01-20
8734	2	2026-09-01	2027-01-20
8735	1	2026-09-01	2027-01-20
8736	2	2026-09-01	2027-01-20
8737	1	2026-09-01	2027-01-20
8738	2	2026-09-01	2027-01-20
8739	1	2026-09-01	2027-01-20
8740	2	2026-09-01	2027-01-20
8741	1	2026-09-01	2027-01-20
8742	2	2026-09-01	2027-01-20
8743	1	2026-09-01	2027-01-20
8744	2	2026-09-01	2027-01-20
8745	1	2026-09-01	2027-01-20
8746	2	2026-09-01	2027-01-20
8747	1	2026-09-01	2027-01-20
8748	2	2026-09-01	2027-01-20
8749	1	2026-09-01	2027-01-20
8750	2	2026-09-01	2027-01-20
8751	1	2026-09-01	2027-01-20
8752	2	2026-09-01	2027-01-20
8753	1	2026-09-01	2027-01-20
8754	2	2026-09-01	2027-01-20
8755	1	2026-09-01	2027-01-20
8756	2	2026-09-01	2027-01-20
8757	1	2026-09-01	2027-01-20
8758	2	2026-09-01	2027-01-20
8759	1	2026-09-01	2027-01-20
8760	2	2026-09-01	2027-01-20
8761	1	2026-09-01	2027-01-20
8762	2	2026-09-01	2027-01-20
8763	1	2026-09-01	2027-01-20
8764	2	2026-09-01	2027-01-20
8765	1	2026-09-01	2027-01-20
8766	2	2026-09-01	2027-01-20
8767	1	2026-09-01	2027-01-20
8768	2	2026-09-01	2027-01-20
8769	1	2026-09-01	2027-01-20
8770	2	2026-09-01	2027-01-20
8771	1	2026-09-01	2027-01-20
8772	2	2026-09-01	2027-01-20
8773	1	2026-09-01	2027-01-20
8774	2	2026-09-01	2027-01-20
8775	1	2026-09-01	2027-01-20
8776	2	2026-09-01	2027-01-20
8777	1	2026-09-01	2027-01-20
8778	2	2026-09-01	2027-01-20
8779	1	2026-09-01	2027-01-20
8780	2	2026-09-01	2027-01-20
8781	1	2026-09-01	2027-01-20
8782	2	2026-09-01	2027-01-20
8783	1	2026-09-01	2027-01-20
8784	2	2026-09-01	2027-01-20
8785	1	2026-09-01	2027-01-20
8786	2	2026-09-01	2027-01-20
8787	1	2026-09-01	2027-01-20
8788	2	2026-09-01	2027-01-20
8789	1	2026-09-01	2027-01-20
8790	2	2026-09-01	2027-01-20
8791	1	2026-09-01	2027-01-20
8792	2	2026-09-01	2027-01-20
8793	1	2026-09-01	2027-01-20
8794	2	2026-09-01	2027-01-20
8795	1	2026-09-01	2027-01-20
8796	2	2026-09-01	2027-01-20
8797	1	2026-09-01	2027-01-20
8798	2	2026-09-01	2027-01-20
8799	1	2026-09-01	2027-01-20
8800	2	2026-09-01	2027-01-20
8801	1	2026-09-01	2027-01-20
8802	2	2026-09-01	2027-01-20
8803	1	2026-09-01	2027-01-20
8804	2	2026-09-01	2027-01-20
8805	1	2026-09-01	2027-01-20
8806	2	2026-09-01	2027-01-20
8807	1	2026-09-01	2027-01-20
8808	2	2026-09-01	2027-01-20
8809	1	2026-09-01	2027-01-20
8810	2	2026-09-01	2027-01-20
8811	1	2026-09-01	2027-01-20
8812	2	2026-09-01	2027-01-20
8813	1	2026-09-01	2027-01-20
8814	2	2026-09-01	2027-01-20
8815	1	2026-09-01	2027-01-20
8816	2	2026-09-01	2027-01-20
8817	1	2026-09-01	2027-01-20
8818	2	2026-09-01	2027-01-20
8819	1	2026-09-01	2027-01-20
8820	2	2026-09-01	2027-01-20
8821	1	2026-09-01	2027-01-20
8822	2	2026-09-01	2027-01-20
8823	1	2026-09-01	2027-01-20
8824	2	2026-09-01	2027-01-20
8825	1	2026-09-01	2027-01-20
8826	2	2026-09-01	2027-01-20
8827	1	2026-09-01	2027-01-20
8828	2	2026-09-01	2027-01-20
8829	1	2026-09-01	2027-01-20
8830	2	2026-09-01	2027-01-20
8831	1	2026-09-01	2027-01-20
8832	2	2026-09-01	2027-01-20
8833	1	2026-09-01	2027-01-20
8834	2	2026-09-01	2027-01-20
8835	1	2026-09-01	2027-01-20
8836	2	2026-09-01	2027-01-20
8837	1	2026-09-01	2027-01-20
8838	2	2026-09-01	2027-01-20
8839	1	2026-09-01	2027-01-20
8840	2	2026-09-01	2027-01-20
8841	1	2026-09-01	2027-01-20
8842	2	2026-09-01	2027-01-20
8843	1	2026-09-01	2027-01-20
8844	2	2026-09-01	2027-01-20
8845	1	2026-09-01	2027-01-20
8846	2	2026-09-01	2027-01-20
8847	1	2026-09-01	2027-01-20
8848	2	2026-09-01	2027-01-20
8849	1	2026-09-01	2027-01-20
8850	2	2026-09-01	2027-01-20
8851	1	2026-09-01	2027-01-20
8852	2	2026-09-01	2027-01-20
8853	1	2026-09-01	2027-01-20
8854	2	2026-09-01	2027-01-20
8855	1	2026-09-01	2027-01-20
8856	2	2026-09-01	2027-01-20
8857	1	2026-09-01	2027-01-20
8858	2	2026-09-01	2027-01-20
8859	1	2026-09-01	2027-01-20
8860	2	2026-09-01	2027-01-20
8861	1	2026-09-01	2027-01-20
8862	2	2026-09-01	2027-01-20
8863	1	2026-09-01	2027-01-20
8864	2	2026-09-01	2027-01-20
8865	1	2026-09-01	2027-01-20
8866	2	2026-09-01	2027-01-20
8867	1	2026-09-01	2027-01-20
8868	2	2026-09-01	2027-01-20
8869	1	2026-09-01	2027-01-20
8870	2	2026-09-01	2027-01-20
8871	1	2026-09-01	2027-01-20
8872	2	2026-09-01	2027-01-20
8873	1	2026-09-01	2027-01-20
8874	2	2026-09-01	2027-01-20
8875	1	2026-09-01	2027-01-20
8876	2	2026-09-01	2027-01-20
8877	1	2026-09-01	2027-01-20
8878	2	2026-09-01	2027-01-20
8879	1	2026-09-01	2027-01-20
8880	2	2026-09-01	2027-01-20
8881	1	2026-09-01	2027-01-20
8882	2	2026-09-01	2027-01-20
8883	1	2026-09-01	2027-01-20
8884	2	2026-09-01	2027-01-20
8885	1	2026-09-01	2027-01-20
8886	2	2026-09-01	2027-01-20
8887	1	2026-09-01	2027-01-20
8888	2	2026-09-01	2027-01-20
8889	1	2026-09-01	2027-01-20
8890	2	2026-09-01	2027-01-20
8891	1	2026-09-01	2027-01-20
8892	2	2026-09-01	2027-01-20
8893	1	2026-09-01	2027-01-20
8894	2	2026-09-01	2027-01-20
8895	1	2026-09-01	2027-01-20
8896	2	2026-09-01	2027-01-20
8897	1	2026-09-01	2027-01-20
8898	2	2026-09-01	2027-01-20
8899	1	2026-09-01	2027-01-20
8900	2	2026-09-01	2027-01-20
8901	1	2026-09-01	2027-01-20
8902	2	2026-09-01	2027-01-20
8903	1	2026-09-01	2027-01-20
8904	2	2026-09-01	2027-01-20
8905	1	2026-09-01	2027-01-20
8906	2	2026-09-01	2027-01-20
8907	1	2026-09-01	2027-01-20
8908	2	2026-09-01	2027-01-20
8909	1	2026-09-01	2027-01-20
8910	2	2026-09-01	2027-01-20
8911	1	2026-09-01	2027-01-20
8912	2	2026-09-01	2027-01-20
8913	1	2026-09-01	2027-01-20
8914	2	2026-09-01	2027-01-20
8915	1	2026-09-01	2027-01-20
8916	2	2026-09-01	2027-01-20
8917	1	2026-09-01	2027-01-20
8918	2	2026-09-01	2027-01-20
8919	1	2026-09-01	2027-01-20
8920	2	2026-09-01	2027-01-20
8921	1	2026-09-01	2027-01-20
8922	2	2026-09-01	2027-01-20
8923	1	2026-09-01	2027-01-20
8924	2	2026-09-01	2027-01-20
8925	1	2026-09-01	2027-01-20
8926	2	2026-09-01	2027-01-20
8927	1	2026-09-01	2027-01-20
8928	2	2026-09-01	2027-01-20
8929	1	2026-09-01	2027-01-20
8930	2	2026-09-01	2027-01-20
8931	1	2026-09-01	2027-01-20
8932	2	2026-09-01	2027-01-20
8933	1	2026-09-01	2027-01-20
8934	2	2026-09-01	2027-01-20
8935	1	2026-09-01	2027-01-20
8936	2	2026-09-01	2027-01-20
8937	1	2026-09-01	2027-01-20
8938	2	2026-09-01	2027-01-20
8939	1	2026-09-01	2027-01-20
8940	2	2026-09-01	2027-01-20
8941	1	2026-09-01	2027-01-20
8942	2	2026-09-01	2027-01-20
8943	1	2026-09-01	2027-01-20
8944	2	2026-09-01	2027-01-20
8945	1	2026-09-01	2027-01-20
8946	2	2026-09-01	2027-01-20
8947	1	2026-09-01	2027-01-20
8948	2	2026-09-01	2027-01-20
8949	1	2026-09-01	2027-01-20
8950	2	2026-09-01	2027-01-20
8951	1	2026-09-01	2027-01-20
8952	2	2026-09-01	2027-01-20
8953	1	2026-09-01	2027-01-20
8954	2	2026-09-01	2027-01-20
8955	1	2026-09-01	2027-01-20
8956	2	2026-09-01	2027-01-20
8957	1	2026-09-01	2027-01-20
8958	2	2026-09-01	2027-01-20
8959	1	2026-09-01	2027-01-20
8960	2	2026-09-01	2027-01-20
8961	1	2026-09-01	2027-01-20
8962	2	2026-09-01	2027-01-20
8963	1	2026-09-01	2027-01-20
8964	2	2026-09-01	2027-01-20
8965	1	2026-09-01	2027-01-20
8966	2	2026-09-01	2027-01-20
8967	1	2026-09-01	2027-01-20
8968	2	2026-09-01	2027-01-20
8969	1	2026-09-01	2027-01-20
8970	2	2026-09-01	2027-01-20
8971	1	2026-09-01	2027-01-20
8972	2	2026-09-01	2027-01-20
8973	1	2026-09-01	2027-01-20
8974	2	2026-09-01	2027-01-20
8975	1	2026-09-01	2027-01-20
8976	2	2026-09-01	2027-01-20
8977	1	2026-09-01	2027-01-20
8978	2	2026-09-01	2027-01-20
8979	1	2026-09-01	2027-01-20
8980	2	2026-09-01	2027-01-20
8981	1	2026-09-01	2027-01-20
8982	2	2026-09-01	2027-01-20
8983	1	2026-09-01	2027-01-20
8984	2	2026-09-01	2027-01-20
8985	1	2026-09-01	2027-01-20
8986	2	2026-09-01	2027-01-20
8987	1	2026-09-01	2027-01-20
8988	2	2026-09-01	2027-01-20
8989	1	2026-09-01	2027-01-20
8990	2	2026-09-01	2027-01-20
8991	1	2026-09-01	2027-01-20
8992	2	2026-09-01	2027-01-20
8993	1	2026-09-01	2027-01-20
8994	2	2026-09-01	2027-01-20
8995	1	2026-09-01	2027-01-20
8996	2	2026-09-01	2027-01-20
8997	1	2026-09-01	2027-01-20
8998	2	2026-09-01	2027-01-20
8999	1	2026-09-01	2027-01-20
9000	2	2026-09-01	2027-01-20
9001	1	2026-09-01	2027-01-20
9002	2	2026-09-01	2027-01-20
9003	1	2026-09-01	2027-01-20
9004	2	2026-09-01	2027-01-20
9005	1	2026-09-01	2027-01-20
9006	2	2026-09-01	2027-01-20
9007	1	2026-09-01	2027-01-20
9008	2	2026-09-01	2027-01-20
9009	1	2026-09-01	2027-01-20
9010	2	2026-09-01	2027-01-20
9011	1	2026-09-01	2027-01-20
9012	2	2026-09-01	2027-01-20
9013	1	2026-09-01	2027-01-20
9014	2	2026-09-01	2027-01-20
9015	1	2026-09-01	2027-01-20
9016	2	2026-09-01	2027-01-20
9017	1	2026-09-01	2027-01-20
9018	2	2026-09-01	2027-01-20
9019	1	2026-09-01	2027-01-20
9020	2	2026-09-01	2027-01-20
9021	1	2026-09-01	2027-01-20
9022	2	2026-09-01	2027-01-20
9023	1	2026-09-01	2027-01-20
9024	2	2026-09-01	2027-01-20
9025	1	2026-09-01	2027-01-20
9026	2	2026-09-01	2027-01-20
9027	1	2026-09-01	2027-01-20
9028	2	2026-09-01	2027-01-20
9029	1	2026-09-01	2027-01-20
9030	2	2026-09-01	2027-01-20
9031	1	2026-09-01	2027-01-20
9032	2	2026-09-01	2027-01-20
9033	1	2026-09-01	2027-01-20
9034	2	2026-09-01	2027-01-20
9035	1	2026-09-01	2027-01-20
9036	2	2026-09-01	2027-01-20
9037	1	2026-09-01	2027-01-20
9038	2	2026-09-01	2027-01-20
9039	1	2026-09-01	2027-01-20
9040	2	2026-09-01	2027-01-20
9041	1	2026-09-01	2027-01-20
9042	2	2026-09-01	2027-01-20
9043	1	2026-09-01	2027-01-20
9044	2	2026-09-01	2027-01-20
9045	1	2026-09-01	2027-01-20
9046	2	2026-09-01	2027-01-20
9047	1	2026-09-01	2027-01-20
9048	2	2026-09-01	2027-01-20
9049	1	2026-09-01	2027-01-20
9050	2	2026-09-01	2027-01-20
9051	1	2026-09-01	2027-01-20
9052	2	2026-09-01	2027-01-20
9053	1	2026-09-01	2027-01-20
9054	2	2026-09-01	2027-01-20
9055	1	2026-09-01	2027-01-20
9056	2	2026-09-01	2027-01-20
9057	1	2026-09-01	2027-01-20
9058	2	2026-09-01	2027-01-20
9059	1	2026-09-01	2027-01-20
9060	2	2026-09-01	2027-01-20
9061	1	2026-09-01	2027-01-20
9062	2	2026-09-01	2027-01-20
9063	1	2026-09-01	2027-01-20
9064	2	2026-09-01	2027-01-20
9065	1	2026-09-01	2027-01-20
9066	2	2026-09-01	2027-01-20
9067	1	2026-09-01	2027-01-20
9068	2	2026-09-01	2027-01-20
9069	1	2026-09-01	2027-01-20
9070	2	2026-09-01	2027-01-20
9071	1	2026-09-01	2027-01-20
9072	2	2026-09-01	2027-01-20
9073	1	2026-09-01	2027-01-20
9074	2	2026-09-01	2027-01-20
9075	1	2026-09-01	2027-01-20
9076	2	2026-09-01	2027-01-20
9077	1	2026-09-01	2027-01-20
9078	2	2026-09-01	2027-01-20
9079	1	2026-09-01	2027-01-20
9080	2	2026-09-01	2027-01-20
9081	1	2026-09-01	2027-01-20
9082	2	2026-09-01	2027-01-20
9083	1	2026-09-01	2027-01-20
9084	2	2026-09-01	2027-01-20
9085	1	2026-09-01	2027-01-20
9086	2	2026-09-01	2027-01-20
9087	1	2026-09-01	2027-01-20
9088	2	2026-09-01	2027-01-20
9089	1	2026-09-01	2027-01-20
9090	2	2026-09-01	2027-01-20
9091	1	2026-09-01	2027-01-20
9092	2	2026-09-01	2027-01-20
9093	1	2026-09-01	2027-01-20
9094	2	2026-09-01	2027-01-20
9095	1	2026-09-01	2027-01-20
9096	2	2026-09-01	2027-01-20
9097	1	2026-09-01	2027-01-20
9098	2	2026-09-01	2027-01-20
9099	1	2026-09-01	2027-01-20
9100	2	2026-09-01	2027-01-20
9101	1	2026-09-01	2027-01-20
9102	2	2026-09-01	2027-01-20
9103	1	2026-09-01	2027-01-20
9104	2	2026-09-01	2027-01-20
9105	1	2026-09-01	2027-01-20
9106	2	2026-09-01	2027-01-20
9107	1	2026-09-01	2027-01-20
9108	2	2026-09-01	2027-01-20
9109	1	2026-09-01	2027-01-20
9110	2	2026-09-01	2027-01-20
9111	1	2026-09-01	2027-01-20
9112	2	2026-09-01	2027-01-20
9113	1	2026-09-01	2027-01-20
9114	2	2026-09-01	2027-01-20
9115	1	2026-09-01	2027-01-20
9116	2	2026-09-01	2027-01-20
9117	1	2026-09-01	2027-01-20
9118	2	2026-09-01	2027-01-20
9119	1	2026-09-01	2027-01-20
9120	2	2026-09-01	2027-01-20
9121	1	2026-09-01	2027-01-20
9122	2	2026-09-01	2027-01-20
9123	1	2026-09-01	2027-01-20
9124	2	2026-09-01	2027-01-20
9125	1	2026-09-01	2027-01-20
9126	2	2026-09-01	2027-01-20
9127	1	2026-09-01	2027-01-20
9128	2	2026-09-01	2027-01-20
9129	1	2026-09-01	2027-01-20
9130	2	2026-09-01	2027-01-20
9131	1	2026-09-01	2027-01-20
9132	2	2026-09-01	2027-01-20
9133	1	2026-09-01	2027-01-20
9134	2	2026-09-01	2027-01-20
9135	1	2026-09-01	2027-01-20
9136	2	2026-09-01	2027-01-20
9137	1	2026-09-01	2027-01-20
9138	2	2026-09-01	2027-01-20
9139	1	2026-09-01	2027-01-20
9140	2	2026-09-01	2027-01-20
9141	1	2026-09-01	2027-01-20
9142	2	2026-09-01	2027-01-20
9143	1	2026-09-01	2027-01-20
9144	2	2026-09-01	2027-01-20
9145	1	2026-09-01	2027-01-20
9146	2	2026-09-01	2027-01-20
9147	1	2026-09-01	2027-01-20
9148	2	2026-09-01	2027-01-20
9149	1	2026-09-01	2027-01-20
9150	2	2026-09-01	2027-01-20
9151	1	2026-09-01	2027-01-20
9152	2	2026-09-01	2027-01-20
9153	1	2026-09-01	2027-01-20
9154	2	2026-09-01	2027-01-20
9155	1	2026-09-01	2027-01-20
9156	2	2026-09-01	2027-01-20
9157	1	2026-09-01	2027-01-20
9158	2	2026-09-01	2027-01-20
9159	1	2026-09-01	2027-01-20
9160	2	2026-09-01	2027-01-20
9161	1	2026-09-01	2027-01-20
9162	2	2026-09-01	2027-01-20
9163	1	2026-09-01	2027-01-20
9164	2	2026-09-01	2027-01-20
9165	1	2026-09-01	2027-01-20
9166	2	2026-09-01	2027-01-20
9167	1	2026-09-01	2027-01-20
9168	2	2026-09-01	2027-01-20
9169	1	2026-09-01	2027-01-20
9170	2	2026-09-01	2027-01-20
9171	1	2026-09-01	2027-01-20
9172	2	2026-09-01	2027-01-20
9173	1	2026-09-01	2027-01-20
9174	2	2026-09-01	2027-01-20
9175	1	2026-09-01	2027-01-20
9176	2	2026-09-01	2027-01-20
9177	1	2026-09-01	2027-01-20
9178	2	2026-09-01	2027-01-20
9179	1	2026-09-01	2027-01-20
9180	2	2026-09-01	2027-01-20
9181	1	2026-09-01	2027-01-20
9182	2	2026-09-01	2027-01-20
9183	1	2026-09-01	2027-01-20
9184	2	2026-09-01	2027-01-20
9185	1	2026-09-01	2027-01-20
9186	2	2026-09-01	2027-01-20
9187	1	2026-09-01	2027-01-20
9188	2	2026-09-01	2027-01-20
9189	1	2026-09-01	2027-01-20
9190	2	2026-09-01	2027-01-20
9191	1	2026-09-01	2027-01-20
9192	2	2026-09-01	2027-01-20
9193	1	2026-09-01	2027-01-20
9194	2	2026-09-01	2027-01-20
9195	1	2026-09-01	2027-01-20
9196	2	2026-09-01	2027-01-20
9197	1	2026-09-01	2027-01-20
9198	2	2026-09-01	2027-01-20
9199	1	2026-09-01	2027-01-20
9200	2	2026-09-01	2027-01-20
9201	1	2026-09-01	2027-01-20
9202	2	2026-09-01	2027-01-20
9203	1	2026-09-01	2027-01-20
9204	2	2026-09-01	2027-01-20
9205	1	2026-09-01	2027-01-20
9206	2	2026-09-01	2027-01-20
9207	1	2026-09-01	2027-01-20
9208	2	2026-09-01	2027-01-20
9209	1	2026-09-01	2027-01-20
9210	2	2026-09-01	2027-01-20
9211	1	2026-09-01	2027-01-20
9212	2	2026-09-01	2027-01-20
9213	1	2026-09-01	2027-01-20
9214	2	2026-09-01	2027-01-20
9215	1	2026-09-01	2027-01-20
9216	2	2026-09-01	2027-01-20
9217	1	2026-09-01	2027-01-20
9218	2	2026-09-01	2027-01-20
9219	1	2026-09-01	2027-01-20
9220	2	2026-09-01	2027-01-20
9221	1	2026-09-01	2027-01-20
9222	2	2026-09-01	2027-01-20
9223	1	2026-09-01	2027-01-20
9224	2	2026-09-01	2027-01-20
9225	1	2026-09-01	2027-01-20
9226	2	2026-09-01	2027-01-20
9227	1	2026-09-01	2027-01-20
9228	2	2026-09-01	2027-01-20
9229	1	2026-09-01	2027-01-20
9230	2	2026-09-01	2027-01-20
9231	1	2026-09-01	2027-01-20
9232	2	2026-09-01	2027-01-20
9233	1	2026-09-01	2027-01-20
9234	2	2026-09-01	2027-01-20
9235	1	2026-09-01	2027-01-20
9236	2	2026-09-01	2027-01-20
9237	1	2026-09-01	2027-01-20
9238	2	2026-09-01	2027-01-20
9239	1	2026-09-01	2027-01-20
9240	2	2026-09-01	2027-01-20
9241	1	2026-09-01	2027-01-20
9242	2	2026-09-01	2027-01-20
9243	1	2026-09-01	2027-01-20
9244	2	2026-09-01	2027-01-20
9245	1	2026-09-01	2027-01-20
9246	2	2026-09-01	2027-01-20
9247	1	2026-09-01	2027-01-20
9248	2	2026-09-01	2027-01-20
9249	1	2026-09-01	2027-01-20
9250	2	2026-09-01	2027-01-20
9251	1	2026-09-01	2027-01-20
9252	2	2026-09-01	2027-01-20
9253	1	2026-09-01	2027-01-20
9254	2	2026-09-01	2027-01-20
9255	1	2026-09-01	2027-01-20
9256	2	2026-09-01	2027-01-20
9257	1	2026-09-01	2027-01-20
9258	2	2026-09-01	2027-01-20
9259	1	2026-09-01	2027-01-20
9260	2	2026-09-01	2027-01-20
9261	1	2026-09-01	2027-01-20
9262	2	2026-09-01	2027-01-20
9263	1	2026-09-01	2027-01-20
9264	2	2026-09-01	2027-01-20
9265	1	2026-09-01	2027-01-20
9266	2	2026-09-01	2027-01-20
9267	1	2026-09-01	2027-01-20
9268	2	2026-09-01	2027-01-20
9269	1	2026-09-01	2027-01-20
9270	2	2026-09-01	2027-01-20
9271	1	2026-09-01	2027-01-20
9272	2	2026-09-01	2027-01-20
9273	1	2026-09-01	2027-01-20
9274	2	2026-09-01	2027-01-20
9275	1	2026-09-01	2027-01-20
9276	2	2026-09-01	2027-01-20
9277	1	2026-09-01	2027-01-20
9278	2	2026-09-01	2027-01-20
9279	1	2026-09-01	2027-01-20
9280	2	2026-09-01	2027-01-20
9281	1	2026-09-01	2027-01-20
9282	2	2026-09-01	2027-01-20
9283	1	2026-09-01	2027-01-20
9284	2	2026-09-01	2027-01-20
9285	1	2026-09-01	2027-01-20
9286	2	2026-09-01	2027-01-20
9287	1	2026-09-01	2027-01-20
9288	2	2026-09-01	2027-01-20
9289	1	2026-09-01	2027-01-20
9290	2	2026-09-01	2027-01-20
9291	1	2026-09-01	2027-01-20
9292	2	2026-09-01	2027-01-20
9293	1	2026-09-01	2027-01-20
9294	2	2026-09-01	2027-01-20
9295	1	2026-09-01	2027-01-20
9296	2	2026-09-01	2027-01-20
9297	1	2026-09-01	2027-01-20
9298	2	2026-09-01	2027-01-20
9299	1	2026-09-01	2027-01-20
9300	2	2026-09-01	2027-01-20
9301	1	2026-09-01	2027-01-20
9302	2	2026-09-01	2027-01-20
9303	1	2026-09-01	2027-01-20
9304	2	2026-09-01	2027-01-20
9305	1	2026-09-01	2027-01-20
9306	2	2026-09-01	2027-01-20
9307	1	2026-09-01	2027-01-20
9308	2	2026-09-01	2027-01-20
9309	1	2026-09-01	2027-01-20
9310	2	2026-09-01	2027-01-20
9311	1	2026-09-01	2027-01-20
9312	2	2026-09-01	2027-01-20
9313	1	2026-09-01	2027-01-20
9314	2	2026-09-01	2027-01-20
9315	1	2026-09-01	2027-01-20
9316	2	2026-09-01	2027-01-20
9317	1	2026-09-01	2027-01-20
9318	2	2026-09-01	2027-01-20
9319	1	2026-09-01	2027-01-20
9320	2	2026-09-01	2027-01-20
9321	1	2026-09-01	2027-01-20
9322	2	2026-09-01	2027-01-20
9323	1	2026-09-01	2027-01-20
9324	2	2026-09-01	2027-01-20
9325	1	2026-09-01	2027-01-20
9326	2	2026-09-01	2027-01-20
9327	1	2026-09-01	2027-01-20
9328	2	2026-09-01	2027-01-20
9329	1	2026-09-01	2027-01-20
9330	2	2026-09-01	2027-01-20
9331	1	2026-09-01	2027-01-20
9332	2	2026-09-01	2027-01-20
9333	1	2026-09-01	2027-01-20
9334	2	2026-09-01	2027-01-20
9335	1	2026-09-01	2027-01-20
9336	2	2026-09-01	2027-01-20
9337	1	2026-09-01	2027-01-20
9338	2	2026-09-01	2027-01-20
9339	1	2026-09-01	2027-01-20
9340	2	2026-09-01	2027-01-20
9341	1	2026-09-01	2027-01-20
9342	2	2026-09-01	2027-01-20
9343	1	2026-09-01	2027-01-20
9344	2	2026-09-01	2027-01-20
9345	1	2026-09-01	2027-01-20
9346	2	2026-09-01	2027-01-20
9347	1	2026-09-01	2027-01-20
9348	2	2026-09-01	2027-01-20
9349	1	2026-09-01	2027-01-20
9350	2	2026-09-01	2027-01-20
9351	1	2026-09-01	2027-01-20
9352	2	2026-09-01	2027-01-20
9353	1	2026-09-01	2027-01-20
9354	2	2026-09-01	2027-01-20
9355	1	2026-09-01	2027-01-20
9356	2	2026-09-01	2027-01-20
9357	1	2026-09-01	2027-01-20
9358	2	2026-09-01	2027-01-20
9359	1	2026-09-01	2027-01-20
9360	2	2026-09-01	2027-01-20
9361	1	2026-09-01	2027-01-20
9362	2	2026-09-01	2027-01-20
9363	1	2026-09-01	2027-01-20
9364	2	2026-09-01	2027-01-20
9365	1	2026-09-01	2027-01-20
9366	2	2026-09-01	2027-01-20
9367	1	2026-09-01	2027-01-20
9368	2	2026-09-01	2027-01-20
9369	1	2026-09-01	2027-01-20
9370	2	2026-09-01	2027-01-20
9371	1	2026-09-01	2027-01-20
9372	2	2026-09-01	2027-01-20
9373	1	2026-09-01	2027-01-20
9374	2	2026-09-01	2027-01-20
9375	1	2026-09-01	2027-01-20
9376	2	2026-09-01	2027-01-20
9377	1	2026-09-01	2027-01-20
9378	2	2026-09-01	2027-01-20
9379	1	2026-09-01	2027-01-20
9380	2	2026-09-01	2027-01-20
9381	1	2026-09-01	2027-01-20
9382	2	2026-09-01	2027-01-20
9383	1	2026-09-01	2027-01-20
9384	2	2026-09-01	2027-01-20
9385	1	2026-09-01	2027-01-20
9386	2	2026-09-01	2027-01-20
9387	1	2026-09-01	2027-01-20
9388	2	2026-09-01	2027-01-20
9389	1	2026-09-01	2027-01-20
9390	2	2026-09-01	2027-01-20
9391	1	2026-09-01	2027-01-20
9392	2	2026-09-01	2027-01-20
9393	1	2026-09-01	2027-01-20
9394	2	2026-09-01	2027-01-20
9395	1	2026-09-01	2027-01-20
9396	2	2026-09-01	2027-01-20
9397	1	2026-09-01	2027-01-20
9398	2	2026-09-01	2027-01-20
9399	1	2026-09-01	2027-01-20
9400	2	2026-09-01	2027-01-20
9401	1	2026-09-01	2027-01-20
9402	2	2026-09-01	2027-01-20
9403	1	2026-09-01	2027-01-20
9404	2	2026-09-01	2027-01-20
9405	1	2026-09-01	2027-01-20
9406	2	2026-09-01	2027-01-20
9407	1	2026-09-01	2027-01-20
9408	2	2026-09-01	2027-01-20
9409	1	2026-09-01	2027-01-20
9410	2	2026-09-01	2027-01-20
9411	1	2026-09-01	2027-01-20
9412	2	2026-09-01	2027-01-20
9413	1	2026-09-01	2027-01-20
9414	2	2026-09-01	2027-01-20
9415	1	2026-09-01	2027-01-20
9416	2	2026-09-01	2027-01-20
9417	1	2026-09-01	2027-01-20
9418	2	2026-09-01	2027-01-20
9419	1	2026-09-01	2027-01-20
9420	2	2026-09-01	2027-01-20
9421	1	2026-09-01	2027-01-20
9422	2	2026-09-01	2027-01-20
9423	1	2026-09-01	2027-01-20
9424	2	2026-09-01	2027-01-20
9425	1	2026-09-01	2027-01-20
9426	2	2026-09-01	2027-01-20
9427	1	2026-09-01	2027-01-20
9428	2	2026-09-01	2027-01-20
9429	1	2026-09-01	2027-01-20
9430	2	2026-09-01	2027-01-20
9431	1	2026-09-01	2027-01-20
9432	2	2026-09-01	2027-01-20
9433	1	2026-09-01	2027-01-20
9434	2	2026-09-01	2027-01-20
9435	1	2026-09-01	2027-01-20
9436	2	2026-09-01	2027-01-20
9437	1	2026-09-01	2027-01-20
9438	2	2026-09-01	2027-01-20
9439	1	2026-09-01	2027-01-20
9440	2	2026-09-01	2027-01-20
9441	1	2026-09-01	2027-01-20
9442	2	2026-09-01	2027-01-20
9443	1	2026-09-01	2027-01-20
9444	2	2026-09-01	2027-01-20
9445	1	2026-09-01	2027-01-20
9446	2	2026-09-01	2027-01-20
9447	1	2026-09-01	2027-01-20
9448	2	2026-09-01	2027-01-20
9449	1	2026-09-01	2027-01-20
9450	2	2026-09-01	2027-01-20
9451	1	2026-09-01	2027-01-20
9452	2	2026-09-01	2027-01-20
9453	1	2026-09-01	2027-01-20
9454	2	2026-09-01	2027-01-20
9455	1	2026-09-01	2027-01-20
9456	2	2026-09-01	2027-01-20
9457	1	2026-09-01	2027-01-20
9458	2	2026-09-01	2027-01-20
9459	1	2026-09-01	2027-01-20
9460	2	2026-09-01	2027-01-20
9461	1	2026-09-01	2027-01-20
9462	2	2026-09-01	2027-01-20
9463	1	2026-09-01	2027-01-20
9464	2	2026-09-01	2027-01-20
9465	1	2026-09-01	2027-01-20
9466	2	2026-09-01	2027-01-20
9467	1	2026-09-01	2027-01-20
9468	2	2026-09-01	2027-01-20
9469	1	2026-09-01	2027-01-20
9470	2	2026-09-01	2027-01-20
9471	1	2026-09-01	2027-01-20
9472	2	2026-09-01	2027-01-20
9473	1	2026-09-01	2027-01-20
9474	2	2026-09-01	2027-01-20
9475	1	2026-09-01	2027-01-20
9476	2	2026-09-01	2027-01-20
9477	1	2026-09-01	2027-01-20
9478	2	2026-09-01	2027-01-20
9479	1	2026-09-01	2027-01-20
9480	2	2026-09-01	2027-01-20
9481	1	2026-09-01	2027-01-20
9482	2	2026-09-01	2027-01-20
9483	1	2026-09-01	2027-01-20
9484	2	2026-09-01	2027-01-20
9485	1	2026-09-01	2027-01-20
9486	2	2026-09-01	2027-01-20
9487	1	2026-09-01	2027-01-20
9488	2	2026-09-01	2027-01-20
9489	1	2026-09-01	2027-01-20
9490	2	2026-09-01	2027-01-20
9491	1	2026-09-01	2027-01-20
9492	2	2026-09-01	2027-01-20
9493	1	2026-09-01	2027-01-20
9494	2	2026-09-01	2027-01-20
9495	1	2026-09-01	2027-01-20
9496	2	2026-09-01	2027-01-20
9497	1	2026-09-01	2027-01-20
9498	2	2026-09-01	2027-01-20
9499	1	2026-09-01	2027-01-20
9500	2	2026-09-01	2027-01-20
9501	1	2026-09-01	2027-01-20
9502	2	2026-09-01	2027-01-20
9503	1	2026-09-01	2027-01-20
9504	2	2026-09-01	2027-01-20
9505	1	2026-09-01	2027-01-20
9506	2	2026-09-01	2027-01-20
9507	1	2026-09-01	2027-01-20
9508	2	2026-09-01	2027-01-20
9509	1	2026-09-01	2027-01-20
9510	2	2026-09-01	2027-01-20
9511	1	2026-09-01	2027-01-20
9512	2	2026-09-01	2027-01-20
9513	1	2026-09-01	2027-01-20
9514	2	2026-09-01	2027-01-20
9515	1	2026-09-01	2027-01-20
9516	2	2026-09-01	2027-01-20
9517	1	2026-09-01	2027-01-20
9518	2	2026-09-01	2027-01-20
9519	1	2026-09-01	2027-01-20
9520	2	2026-09-01	2027-01-20
9521	1	2026-09-01	2027-01-20
9522	2	2026-09-01	2027-01-20
9523	1	2026-09-01	2027-01-20
9524	2	2026-09-01	2027-01-20
9525	1	2026-09-01	2027-01-20
9526	2	2026-09-01	2027-01-20
9527	1	2026-09-01	2027-01-20
9528	2	2026-09-01	2027-01-20
9529	1	2026-09-01	2027-01-20
9530	2	2026-09-01	2027-01-20
9531	1	2026-09-01	2027-01-20
9532	2	2026-09-01	2027-01-20
9533	1	2026-09-01	2027-01-20
9534	2	2026-09-01	2027-01-20
9535	1	2026-09-01	2027-01-20
9536	2	2026-09-01	2027-01-20
9537	1	2026-09-01	2027-01-20
9538	2	2026-09-01	2027-01-20
9539	1	2026-09-01	2027-01-20
9540	2	2026-09-01	2027-01-20
9541	1	2026-09-01	2027-01-20
9542	2	2026-09-01	2027-01-20
9543	1	2026-09-01	2027-01-20
9544	2	2026-09-01	2027-01-20
9545	1	2026-09-01	2027-01-20
9546	2	2026-09-01	2027-01-20
9547	1	2026-09-01	2027-01-20
9548	2	2026-09-01	2027-01-20
9549	1	2026-09-01	2027-01-20
9550	2	2026-09-01	2027-01-20
9551	1	2026-09-01	2027-01-20
9552	2	2026-09-01	2027-01-20
9553	1	2026-09-01	2027-01-20
9554	2	2026-09-01	2027-01-20
9555	1	2026-09-01	2027-01-20
9556	2	2026-09-01	2027-01-20
9557	1	2026-09-01	2027-01-20
9558	2	2026-09-01	2027-01-20
9559	1	2026-09-01	2027-01-20
9560	2	2026-09-01	2027-01-20
9561	1	2026-09-01	2027-01-20
9562	2	2026-09-01	2027-01-20
9563	1	2026-09-01	2027-01-20
9564	2	2026-09-01	2027-01-20
9565	1	2026-09-01	2027-01-20
9566	2	2026-09-01	2027-01-20
9567	1	2026-09-01	2027-01-20
9568	2	2026-09-01	2027-01-20
9569	1	2026-09-01	2027-01-20
9570	2	2026-09-01	2027-01-20
9571	1	2026-09-01	2027-01-20
9572	2	2026-09-01	2027-01-20
9573	1	2026-09-01	2027-01-20
9574	2	2026-09-01	2027-01-20
9575	1	2026-09-01	2027-01-20
9576	2	2026-09-01	2027-01-20
9577	1	2026-09-01	2027-01-20
9578	2	2026-09-01	2027-01-20
9579	1	2026-09-01	2027-01-20
9580	2	2026-09-01	2027-01-20
9581	1	2026-09-01	2027-01-20
9582	2	2026-09-01	2027-01-20
9583	1	2026-09-01	2027-01-20
9584	2	2026-09-01	2027-01-20
9585	1	2026-09-01	2027-01-20
9586	2	2026-09-01	2027-01-20
9587	1	2026-09-01	2027-01-20
9588	2	2026-09-01	2027-01-20
9589	1	2026-09-01	2027-01-20
9590	2	2026-09-01	2027-01-20
9591	1	2026-09-01	2027-01-20
9592	2	2026-09-01	2027-01-20
9593	1	2026-09-01	2027-01-20
9594	2	2026-09-01	2027-01-20
9595	1	2026-09-01	2027-01-20
9596	2	2026-09-01	2027-01-20
9597	1	2026-09-01	2027-01-20
9598	2	2026-09-01	2027-01-20
9599	1	2026-09-01	2027-01-20
9600	2	2026-09-01	2027-01-20
9601	1	2026-09-01	2027-01-20
9602	2	2026-09-01	2027-01-20
9603	1	2026-09-01	2027-01-20
9604	2	2026-09-01	2027-01-20
9605	1	2026-09-01	2027-01-20
9606	2	2026-09-01	2027-01-20
9607	1	2026-09-01	2027-01-20
9608	2	2026-09-01	2027-01-20
9609	1	2026-09-01	2027-01-20
9610	2	2026-09-01	2027-01-20
9611	1	2026-09-01	2027-01-20
9612	2	2026-09-01	2027-01-20
9613	1	2026-09-01	2027-01-20
9614	2	2026-09-01	2027-01-20
9615	1	2026-09-01	2027-01-20
9616	2	2026-09-01	2027-01-20
9617	1	2026-09-01	2027-01-20
9618	2	2026-09-01	2027-01-20
9619	1	2026-09-01	2027-01-20
9620	2	2026-09-01	2027-01-20
9621	1	2026-09-01	2027-01-20
9622	2	2026-09-01	2027-01-20
9623	1	2026-09-01	2027-01-20
9624	2	2026-09-01	2027-01-20
9625	1	2026-09-01	2027-01-20
9626	2	2026-09-01	2027-01-20
9627	1	2026-09-01	2027-01-20
9628	2	2026-09-01	2027-01-20
9629	1	2026-09-01	2027-01-20
9630	2	2026-09-01	2027-01-20
9631	1	2026-09-01	2027-01-20
9632	2	2026-09-01	2027-01-20
9633	1	2026-09-01	2027-01-20
9634	2	2026-09-01	2027-01-20
9635	1	2026-09-01	2027-01-20
9636	2	2026-09-01	2027-01-20
9637	1	2026-09-01	2027-01-20
9638	2	2026-09-01	2027-01-20
9639	1	2026-09-01	2027-01-20
9640	2	2026-09-01	2027-01-20
9641	1	2026-09-01	2027-01-20
9642	2	2026-09-01	2027-01-20
9643	1	2026-09-01	2027-01-20
9644	2	2026-09-01	2027-01-20
9645	1	2026-09-01	2027-01-20
9646	2	2026-09-01	2027-01-20
9647	1	2026-09-01	2027-01-20
9648	2	2026-09-01	2027-01-20
9649	1	2026-09-01	2027-01-20
9650	2	2026-09-01	2027-01-20
9651	1	2026-09-01	2027-01-20
9652	2	2026-09-01	2027-01-20
9653	1	2026-09-01	2027-01-20
9654	2	2026-09-01	2027-01-20
9655	1	2026-09-01	2027-01-20
9656	2	2026-09-01	2027-01-20
9657	1	2026-09-01	2027-01-20
9658	2	2026-09-01	2027-01-20
9659	1	2026-09-01	2027-01-20
9660	2	2026-09-01	2027-01-20
9661	1	2026-09-01	2027-01-20
9662	2	2026-09-01	2027-01-20
9663	1	2026-09-01	2027-01-20
9664	2	2026-09-01	2027-01-20
9665	1	2026-09-01	2027-01-20
9666	2	2026-09-01	2027-01-20
9667	1	2026-09-01	2027-01-20
9668	2	2026-09-01	2027-01-20
9669	1	2026-09-01	2027-01-20
9670	2	2026-09-01	2027-01-20
9671	1	2026-09-01	2027-01-20
9672	2	2026-09-01	2027-01-20
9673	1	2026-09-01	2027-01-20
9674	2	2026-09-01	2027-01-20
9675	1	2026-09-01	2027-01-20
9676	2	2026-09-01	2027-01-20
9677	1	2026-09-01	2027-01-20
9678	2	2026-09-01	2027-01-20
9679	1	2026-09-01	2027-01-20
9680	2	2026-09-01	2027-01-20
9681	1	2026-09-01	2027-01-20
9682	2	2026-09-01	2027-01-20
9683	1	2026-09-01	2027-01-20
9684	2	2026-09-01	2027-01-20
9685	1	2026-09-01	2027-01-20
9686	2	2026-09-01	2027-01-20
9687	1	2026-09-01	2027-01-20
9688	2	2026-09-01	2027-01-20
9689	1	2026-09-01	2027-01-20
9690	2	2026-09-01	2027-01-20
9691	1	2026-09-01	2027-01-20
9692	2	2026-09-01	2027-01-20
9693	1	2026-09-01	2027-01-20
9694	2	2026-09-01	2027-01-20
9695	1	2026-09-01	2027-01-20
9696	2	2026-09-01	2027-01-20
9697	1	2026-09-01	2027-01-20
9698	2	2026-09-01	2027-01-20
9699	1	2026-09-01	2027-01-20
9700	2	2026-09-01	2027-01-20
9701	1	2026-09-01	2027-01-20
9702	2	2026-09-01	2027-01-20
9703	1	2026-09-01	2027-01-20
9704	2	2026-09-01	2027-01-20
9705	1	2026-09-01	2027-01-20
9706	2	2026-09-01	2027-01-20
9707	1	2026-09-01	2027-01-20
9708	2	2026-09-01	2027-01-20
9709	1	2026-09-01	2027-01-20
9710	2	2026-09-01	2027-01-20
9711	1	2026-09-01	2027-01-20
9712	2	2026-09-01	2027-01-20
9713	1	2026-09-01	2027-01-20
9714	2	2026-09-01	2027-01-20
9715	1	2026-09-01	2027-01-20
9716	2	2026-09-01	2027-01-20
9717	1	2026-09-01	2027-01-20
9718	2	2026-09-01	2027-01-20
9719	1	2026-09-01	2027-01-20
9720	2	2026-09-01	2027-01-20
9721	1	2026-09-01	2027-01-20
9722	2	2026-09-01	2027-01-20
9723	1	2026-09-01	2027-01-20
9724	2	2026-09-01	2027-01-20
9725	1	2026-09-01	2027-01-20
9726	2	2026-09-01	2027-01-20
9727	1	2026-09-01	2027-01-20
9728	2	2026-09-01	2027-01-20
9729	1	2026-09-01	2027-01-20
9730	2	2026-09-01	2027-01-20
9731	1	2026-09-01	2027-01-20
9732	2	2026-09-01	2027-01-20
9733	1	2026-09-01	2027-01-20
9734	2	2026-09-01	2027-01-20
9735	1	2026-09-01	2027-01-20
9736	2	2026-09-01	2027-01-20
9737	1	2026-09-01	2027-01-20
9738	2	2026-09-01	2027-01-20
9739	1	2026-09-01	2027-01-20
9740	2	2026-09-01	2027-01-20
9741	1	2026-09-01	2027-01-20
9742	2	2026-09-01	2027-01-20
9743	1	2026-09-01	2027-01-20
9744	2	2026-09-01	2027-01-20
9745	1	2026-09-01	2027-01-20
9746	2	2026-09-01	2027-01-20
9747	1	2026-09-01	2027-01-20
9748	2	2026-09-01	2027-01-20
9749	1	2026-09-01	2027-01-20
9750	2	2026-09-01	2027-01-20
9751	1	2026-09-01	2027-01-20
9752	2	2026-09-01	2027-01-20
9753	1	2026-09-01	2027-01-20
9754	2	2026-09-01	2027-01-20
9755	1	2026-09-01	2027-01-20
9756	2	2026-09-01	2027-01-20
9757	1	2026-09-01	2027-01-20
9758	2	2026-09-01	2027-01-20
9759	1	2026-09-01	2027-01-20
9760	2	2026-09-01	2027-01-20
9761	1	2026-09-01	2027-01-20
9762	2	2026-09-01	2027-01-20
9763	1	2026-09-01	2027-01-20
9764	2	2026-09-01	2027-01-20
9765	1	2026-09-01	2027-01-20
9766	2	2026-09-01	2027-01-20
9767	1	2026-09-01	2027-01-20
9768	2	2026-09-01	2027-01-20
9769	1	2026-09-01	2027-01-20
9770	2	2026-09-01	2027-01-20
9771	1	2026-09-01	2027-01-20
9772	2	2026-09-01	2027-01-20
9773	1	2026-09-01	2027-01-20
9774	2	2026-09-01	2027-01-20
9775	1	2026-09-01	2027-01-20
9776	2	2026-09-01	2027-01-20
9777	1	2026-09-01	2027-01-20
9778	2	2026-09-01	2027-01-20
9779	1	2026-09-01	2027-01-20
9780	2	2026-09-01	2027-01-20
9781	1	2026-09-01	2027-01-20
9782	2	2026-09-01	2027-01-20
9783	1	2026-09-01	2027-01-20
9784	2	2026-09-01	2027-01-20
9785	1	2026-09-01	2027-01-20
9786	2	2026-09-01	2027-01-20
9787	1	2026-09-01	2027-01-20
9788	2	2026-09-01	2027-01-20
9789	1	2026-09-01	2027-01-20
9790	2	2026-09-01	2027-01-20
9791	1	2026-09-01	2027-01-20
9792	2	2026-09-01	2027-01-20
9793	1	2026-09-01	2027-01-20
9794	2	2026-09-01	2027-01-20
9795	1	2026-09-01	2027-01-20
9796	2	2026-09-01	2027-01-20
9797	1	2026-09-01	2027-01-20
9798	2	2026-09-01	2027-01-20
9799	1	2026-09-01	2027-01-20
9800	2	2026-09-01	2027-01-20
9801	1	2026-09-01	2027-01-20
9802	2	2026-09-01	2027-01-20
9803	1	2026-09-01	2027-01-20
9804	2	2026-09-01	2027-01-20
9805	1	2026-09-01	2027-01-20
9806	2	2026-09-01	2027-01-20
9807	1	2026-09-01	2027-01-20
9808	2	2026-09-01	2027-01-20
9809	1	2026-09-01	2027-01-20
9810	2	2026-09-01	2027-01-20
9811	1	2026-09-01	2027-01-20
9812	2	2026-09-01	2027-01-20
9813	1	2026-09-01	2027-01-20
9814	2	2026-09-01	2027-01-20
9815	1	2026-09-01	2027-01-20
9816	2	2026-09-01	2027-01-20
9817	1	2026-09-01	2027-01-20
9818	2	2026-09-01	2027-01-20
9819	1	2026-09-01	2027-01-20
9820	2	2026-09-01	2027-01-20
9821	1	2026-09-01	2027-01-20
9822	2	2026-09-01	2027-01-20
9823	1	2026-09-01	2027-01-20
9824	2	2026-09-01	2027-01-20
9825	1	2026-09-01	2027-01-20
9826	2	2026-09-01	2027-01-20
9827	1	2026-09-01	2027-01-20
9828	2	2026-09-01	2027-01-20
9829	1	2026-09-01	2027-01-20
9830	2	2026-09-01	2027-01-20
9831	1	2026-09-01	2027-01-20
9832	2	2026-09-01	2027-01-20
9833	1	2026-09-01	2027-01-20
9834	2	2026-09-01	2027-01-20
9835	1	2026-09-01	2027-01-20
9836	2	2026-09-01	2027-01-20
9837	1	2026-09-01	2027-01-20
9838	2	2026-09-01	2027-01-20
9839	1	2026-09-01	2027-01-20
9840	2	2026-09-01	2027-01-20
9841	1	2026-09-01	2027-01-20
9842	2	2026-09-01	2027-01-20
9843	1	2026-09-01	2027-01-20
9844	2	2026-09-01	2027-01-20
9845	1	2026-09-01	2027-01-20
9846	2	2026-09-01	2027-01-20
9847	1	2026-09-01	2027-01-20
9848	2	2026-09-01	2027-01-20
9849	1	2026-09-01	2027-01-20
9850	2	2026-09-01	2027-01-20
9851	1	2026-09-01	2027-01-20
9852	2	2026-09-01	2027-01-20
9853	1	2026-09-01	2027-01-20
9854	2	2026-09-01	2027-01-20
9855	1	2026-09-01	2027-01-20
9856	2	2026-09-01	2027-01-20
9857	1	2026-09-01	2027-01-20
9858	2	2026-09-01	2027-01-20
9859	1	2026-09-01	2027-01-20
9860	2	2026-09-01	2027-01-20
9861	1	2026-09-01	2027-01-20
9862	2	2026-09-01	2027-01-20
9863	1	2026-09-01	2027-01-20
9864	2	2026-09-01	2027-01-20
9865	1	2026-09-01	2027-01-20
9866	2	2026-09-01	2027-01-20
9867	1	2026-09-01	2027-01-20
9868	2	2026-09-01	2027-01-20
9869	1	2026-09-01	2027-01-20
9870	2	2026-09-01	2027-01-20
9871	1	2026-09-01	2027-01-20
9872	2	2026-09-01	2027-01-20
9873	1	2026-09-01	2027-01-20
9874	2	2026-09-01	2027-01-20
9875	1	2026-09-01	2027-01-20
9876	2	2026-09-01	2027-01-20
9877	1	2026-09-01	2027-01-20
9878	2	2026-09-01	2027-01-20
9879	1	2026-09-01	2027-01-20
9880	2	2026-09-01	2027-01-20
9881	1	2026-09-01	2027-01-20
9882	2	2026-09-01	2027-01-20
9883	1	2026-09-01	2027-01-20
9884	2	2026-09-01	2027-01-20
9885	1	2026-09-01	2027-01-20
9886	2	2026-09-01	2027-01-20
9887	1	2026-09-01	2027-01-20
9888	2	2026-09-01	2027-01-20
9889	1	2026-09-01	2027-01-20
9890	2	2026-09-01	2027-01-20
9891	1	2026-09-01	2027-01-20
9892	2	2026-09-01	2027-01-20
9893	1	2026-09-01	2027-01-20
9894	2	2026-09-01	2027-01-20
9895	1	2026-09-01	2027-01-20
9896	2	2026-09-01	2027-01-20
9897	1	2026-09-01	2027-01-20
9898	2	2026-09-01	2027-01-20
9899	1	2026-09-01	2027-01-20
9900	2	2026-09-01	2027-01-20
9901	1	2026-09-01	2027-01-20
9902	2	2026-09-01	2027-01-20
9903	1	2026-09-01	2027-01-20
9904	2	2026-09-01	2027-01-20
9905	1	2026-09-01	2027-01-20
9906	2	2026-09-01	2027-01-20
9907	1	2026-09-01	2027-01-20
9908	2	2026-09-01	2027-01-20
9909	1	2026-09-01	2027-01-20
9910	2	2026-09-01	2027-01-20
9911	1	2026-09-01	2027-01-20
9912	2	2026-09-01	2027-01-20
9913	1	2026-09-01	2027-01-20
9914	2	2026-09-01	2027-01-20
9915	1	2026-09-01	2027-01-20
9916	2	2026-09-01	2027-01-20
9917	1	2026-09-01	2027-01-20
9918	2	2026-09-01	2027-01-20
9919	1	2026-09-01	2027-01-20
9920	2	2026-09-01	2027-01-20
9921	1	2026-09-01	2027-01-20
9922	2	2026-09-01	2027-01-20
9923	1	2026-09-01	2027-01-20
9924	2	2026-09-01	2027-01-20
9925	1	2026-09-01	2027-01-20
9926	2	2026-09-01	2027-01-20
9927	1	2026-09-01	2027-01-20
9928	2	2026-09-01	2027-01-20
9929	1	2026-09-01	2027-01-20
9930	2	2026-09-01	2027-01-20
9931	1	2026-09-01	2027-01-20
9932	2	2026-09-01	2027-01-20
9933	1	2026-09-01	2027-01-20
9934	2	2026-09-01	2027-01-20
9935	1	2026-09-01	2027-01-20
9936	2	2026-09-01	2027-01-20
9937	1	2026-09-01	2027-01-20
9938	2	2026-09-01	2027-01-20
9939	1	2026-09-01	2027-01-20
9940	2	2026-09-01	2027-01-20
9941	1	2026-09-01	2027-01-20
9942	2	2026-09-01	2027-01-20
9943	1	2026-09-01	2027-01-20
9944	2	2026-09-01	2027-01-20
9945	1	2026-09-01	2027-01-20
9946	2	2026-09-01	2027-01-20
9947	1	2026-09-01	2027-01-20
9948	2	2026-09-01	2027-01-20
9949	1	2026-09-01	2027-01-20
9950	2	2026-09-01	2027-01-20
9951	1	2026-09-01	2027-01-20
9952	2	2026-09-01	2027-01-20
9953	1	2026-09-01	2027-01-20
9954	2	2026-09-01	2027-01-20
9955	1	2026-09-01	2027-01-20
9956	2	2026-09-01	2027-01-20
9957	1	2026-09-01	2027-01-20
9958	2	2026-09-01	2027-01-20
9959	1	2026-09-01	2027-01-20
9960	2	2026-09-01	2027-01-20
9961	1	2026-09-01	2027-01-20
9962	2	2026-09-01	2027-01-20
9963	1	2026-09-01	2027-01-20
9964	2	2026-09-01	2027-01-20
9965	1	2026-09-01	2027-01-20
9966	2	2026-09-01	2027-01-20
9967	1	2026-09-01	2027-01-20
9968	2	2026-09-01	2027-01-20
9969	1	2026-09-01	2027-01-20
9970	2	2026-09-01	2027-01-20
9971	1	2026-09-01	2027-01-20
9972	2	2026-09-01	2027-01-20
9973	1	2026-09-01	2027-01-20
9974	2	2026-09-01	2027-01-20
9975	1	2026-09-01	2027-01-20
9976	2	2026-09-01	2027-01-20
9977	1	2026-09-01	2027-01-20
9978	2	2026-09-01	2027-01-20
9979	1	2026-09-01	2027-01-20
9980	2	2026-09-01	2027-01-20
9981	1	2026-09-01	2027-01-20
9982	2	2026-09-01	2027-01-20
9983	1	2026-09-01	2027-01-20
9984	2	2026-09-01	2027-01-20
9985	1	2026-09-01	2027-01-20
9986	2	2026-09-01	2027-01-20
9987	1	2026-09-01	2027-01-20
9988	2	2026-09-01	2027-01-20
9989	1	2026-09-01	2027-01-20
9990	2	2026-09-01	2027-01-20
9991	1	2026-09-01	2027-01-20
9992	2	2026-09-01	2027-01-20
9993	1	2026-09-01	2027-01-20
9994	2	2026-09-01	2027-01-20
9995	1	2026-09-01	2027-01-20
9996	2	2026-09-01	2027-01-20
9997	1	2026-09-01	2027-01-20
9998	2	2026-09-01	2027-01-20
9999	1	2026-09-01	2027-01-20
10000	2	2026-09-01	2027-01-20
\.


--
-- TOC entry 5442 (class 0 OID 19407)
-- Dependencies: 250
-- Data for Name: student_import; Type: TABLE DATA; Schema: stg; Owner: app_owner
--

COPY stg.student_import (staging_id, student_number, full_name, group_code, admission_date, source_file, loaded_at, processing_status) FROM stdin;
1	ST-2026-101	Алексеев Николай Сергеевич	ИБ-441	2026-09-01	students_2026.csv	2026-09-21 00:43:19.664262+07	pending
2	ST-2026-102	Васильева Ольга Андреевна	ИБ-441	2026-09-01	students_2026.csv	2026-09-21 00:43:19.664262+07	pending
3	ST-2026-103	Егоров Артём Павлович	ИБ-441	2026-09-01	students_2026.csv	2026-09-21 00:43:19.664262+07	pending
\.


--
-- TOC entry 5570 (class 0 OID 0)
-- Dependencies: 239
-- Name: course_offerings_course_offering_id_seq; Type: SEQUENCE SET; Schema: app; Owner: app_owner
--

SELECT pg_catalog.setval('app.course_offerings_course_offering_id_seq', 21, true);


--
-- TOC entry 5571 (class 0 OID 0)
-- Dependencies: 241
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE SET; Schema: app; Owner: app_owner
--

SELECT pg_catalog.setval('app.enrollments_enrollment_id_seq', 25, true);


--
-- TOC entry 5572 (class 0 OID 0)
-- Dependencies: 243
-- Name: grades_grade_id_seq; Type: SEQUENCE SET; Schema: app; Owner: app_owner
--

SELECT pg_catalog.setval('app.grades_grade_id_seq', 34, true);


--
-- TOC entry 5573 (class 0 OID 0)
-- Dependencies: 234
-- Name: persons_person_id_seq; Type: SEQUENCE SET; Schema: app; Owner: app_owner
--

SELECT pg_catalog.setval('app.persons_person_id_seq', 17, true);


--
-- TOC entry 5574 (class 0 OID 0)
-- Dependencies: 247
-- Name: change_log_change_id_seq; Type: SEQUENCE SET; Schema: audit; Owner: postgres
--

SELECT pg_catalog.setval('audit.change_log_change_id_seq', 113, true);


--
-- TOC entry 5575 (class 0 OID 0)
-- Dependencies: 253
-- Name: function_calls_call_id_seq; Type: SEQUENCE SET; Schema: audit; Owner: postgres
--

SELECT pg_catalog.setval('audit.function_calls_call_id_seq', 41, true);


--
-- TOC entry 5576 (class 0 OID 0)
-- Dependencies: 245
-- Name: login_log_login_id_seq; Type: SEQUENCE SET; Schema: audit; Owner: postgres
--

SELECT pg_catalog.setval('audit.login_log_login_id_seq', 325, true);


--
-- TOC entry 5577 (class 0 OID 0)
-- Dependencies: 266
-- Name: row_change_log_change_id_seq; Type: SEQUENCE SET; Schema: audit; Owner: postgres
--

SELECT pg_catalog.setval('audit.row_change_log_change_id_seq', 17, true);


--
-- TOC entry 5578 (class 0 OID 0)
-- Dependencies: 269
-- Name: temp_access_log_request_id_seq; Type: SEQUENCE SET; Schema: audit; Owner: postgres
--

SELECT pg_catalog.setval('audit.temp_access_log_request_id_seq', 5, true);


--
-- TOC entry 5579 (class 0 OID 0)
-- Dependencies: 228
-- Name: academic_groups_group_id_seq; Type: SEQUENCE SET; Schema: ref; Owner: app_owner
--

SELECT pg_catalog.setval('ref.academic_groups_group_id_seq', 10, true);


--
-- TOC entry 5580 (class 0 OID 0)
-- Dependencies: 224
-- Name: departments_department_id_seq; Type: SEQUENCE SET; Schema: ref; Owner: app_owner
--

SELECT pg_catalog.setval('ref.departments_department_id_seq', 5, true);


--
-- TOC entry 5581 (class 0 OID 0)
-- Dependencies: 230
-- Name: disciplines_discipline_id_seq; Type: SEQUENCE SET; Schema: ref; Owner: app_owner
--

SELECT pg_catalog.setval('ref.disciplines_discipline_id_seq', 12, true);


--
-- TOC entry 5582 (class 0 OID 0)
-- Dependencies: 226
-- Name: education_programs_program_id_seq; Type: SEQUENCE SET; Schema: ref; Owner: app_owner
--

SELECT pg_catalog.setval('ref.education_programs_program_id_seq', 6, true);


--
-- TOC entry 5583 (class 0 OID 0)
-- Dependencies: 261
-- Name: segment_actors_actor_id_seq; Type: SEQUENCE SET; Schema: ref; Owner: app_owner
--

SELECT pg_catalog.setval('ref.segment_actors_actor_id_seq', 4, true);


--
-- TOC entry 5584 (class 0 OID 0)
-- Dependencies: 259
-- Name: segment_segment_id_seq; Type: SEQUENCE SET; Schema: ref; Owner: app_owner
--

SELECT pg_catalog.setval('ref.segment_segment_id_seq', 5, true);


--
-- TOC entry 5585 (class 0 OID 0)
-- Dependencies: 232
-- Name: semesters_semester_id_seq; Type: SEQUENCE SET; Schema: ref; Owner: app_owner
--

SELECT pg_catalog.setval('ref.semesters_semester_id_seq', 4, true);


--
-- TOC entry 5586 (class 0 OID 0)
-- Dependencies: 251
-- Name: ddl_test_test_id_seq; Type: SEQUENCE SET; Schema: stg; Owner: app_owner
--

SELECT pg_catalog.setval('stg.ddl_test_test_id_seq', 1, false);


--
-- TOC entry 5587 (class 0 OID 0)
-- Dependencies: 255
-- Name: semester_check_test_test_id_seq; Type: SEQUENCE SET; Schema: stg; Owner: postgres
--

SELECT pg_catalog.setval('stg.semester_check_test_test_id_seq', 10000, true);


--
-- TOC entry 5588 (class 0 OID 0)
-- Dependencies: 257
-- Name: semester_trigger_test_test_id_seq; Type: SEQUENCE SET; Schema: stg; Owner: postgres
--

SELECT pg_catalog.setval('stg.semester_trigger_test_test_id_seq', 10000, true);


--
-- TOC entry 5589 (class 0 OID 0)
-- Dependencies: 249
-- Name: student_import_staging_id_seq; Type: SEQUENCE SET; Schema: stg; Owner: app_owner
--

SELECT pg_catalog.setval('stg.student_import_staging_id_seq', 5, true);


--
-- TOC entry 5124 (class 2606 OID 19296)
-- Name: course_offerings pk_course_offerings; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.course_offerings
    ADD CONSTRAINT pk_course_offerings PRIMARY KEY (course_offering_id);


--
-- TOC entry 5133 (class 2606 OID 19335)
-- Name: enrollments pk_enrollments; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.enrollments
    ADD CONSTRAINT pk_enrollments PRIMARY KEY (enrollment_id);


--
-- TOC entry 5140 (class 2606 OID 19365)
-- Name: grades pk_grades; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.grades
    ADD CONSTRAINT pk_grades PRIMARY KEY (grade_id);


--
-- TOC entry 5099 (class 2606 OID 19225)
-- Name: personal_files pk_personal_files; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.personal_files
    ADD CONSTRAINT pk_personal_files PRIMARY KEY (person_id);


--
-- TOC entry 5095 (class 2606 OID 19216)
-- Name: persons pk_persons; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.persons
    ADD CONSTRAINT pk_persons PRIMARY KEY (person_id);


--
-- TOC entry 5107 (class 2606 OID 19245)
-- Name: students pk_students; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.students
    ADD CONSTRAINT pk_students PRIMARY KEY (student_id);


--
-- TOC entry 5114 (class 2606 OID 19270)
-- Name: teachers pk_teachers; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.teachers
    ADD CONSTRAINT pk_teachers PRIMARY KEY (teacher_id);


--
-- TOC entry 5126 (class 2606 OID 19298)
-- Name: course_offerings uq_course_offerings; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.course_offerings
    ADD CONSTRAINT uq_course_offerings UNIQUE (discipline_id, group_id, semester_id);


--
-- TOC entry 5135 (class 2606 OID 19337)
-- Name: enrollments uq_enrollments_student_course; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.enrollments
    ADD CONSTRAINT uq_enrollments_student_course UNIQUE (course_offering_id, student_id);


--
-- TOC entry 5101 (class 2606 OID 19229)
-- Name: personal_files uq_personal_files_email; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.personal_files
    ADD CONSTRAINT uq_personal_files_email UNIQUE (email);


--
-- TOC entry 5103 (class 2606 OID 19465)
-- Name: personal_files uq_personal_files_passport_hash; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.personal_files
    ADD CONSTRAINT uq_personal_files_passport_hash UNIQUE (passport_hash);


--
-- TOC entry 5109 (class 2606 OID 19247)
-- Name: students uq_students_number; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.students
    ADD CONSTRAINT uq_students_number UNIQUE (student_number);


--
-- TOC entry 5116 (class 2606 OID 19272)
-- Name: teachers uq_teachers_employee_number; Type: CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.teachers
    ADD CONSTRAINT uq_teachers_employee_number UNIQUE (employee_number);


--
-- TOC entry 5150 (class 2606 OID 19503)
-- Name: function_calls function_calls_pkey; Type: CONSTRAINT; Schema: audit; Owner: postgres
--

ALTER TABLE ONLY audit.function_calls
    ADD CONSTRAINT function_calls_pkey PRIMARY KEY (call_id);


--
-- TOC entry 5144 (class 2606 OID 19399)
-- Name: change_log pk_change_log; Type: CONSTRAINT; Schema: audit; Owner: postgres
--

ALTER TABLE ONLY audit.change_log
    ADD CONSTRAINT pk_change_log PRIMARY KEY (change_id);


--
-- TOC entry 5142 (class 2606 OID 19383)
-- Name: login_log pk_login_log; Type: CONSTRAINT; Schema: audit; Owner: postgres
--

ALTER TABLE ONLY audit.login_log
    ADD CONSTRAINT pk_login_log PRIMARY KEY (login_id);


--
-- TOC entry 5174 (class 2606 OID 19770)
-- Name: row_change_log_archive row_change_log_archive_pkey; Type: CONSTRAINT; Schema: audit; Owner: postgres
--

ALTER TABLE ONLY audit.row_change_log_archive
    ADD CONSTRAINT row_change_log_archive_pkey PRIMARY KEY (change_id);


--
-- TOC entry 5171 (class 2606 OID 19748)
-- Name: row_change_log row_change_log_pkey; Type: CONSTRAINT; Schema: audit; Owner: postgres
--

ALTER TABLE ONLY audit.row_change_log
    ADD CONSTRAINT row_change_log_pkey PRIMARY KEY (change_id);


--
-- TOC entry 5176 (class 2606 OID 19790)
-- Name: temp_access_log temp_access_log_pkey; Type: CONSTRAINT; Schema: audit; Owner: postgres
--

ALTER TABLE ONLY audit.temp_access_log
    ADD CONSTRAINT temp_access_log_pkey PRIMARY KEY (request_id);


--
-- TOC entry 5081 (class 2606 OID 19162)
-- Name: academic_groups pk_academic_groups; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.academic_groups
    ADD CONSTRAINT pk_academic_groups PRIMARY KEY (group_id);


--
-- TOC entry 5069 (class 2606 OID 19127)
-- Name: departments pk_departments; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.departments
    ADD CONSTRAINT pk_departments PRIMARY KEY (department_id);


--
-- TOC entry 5086 (class 2606 OID 19184)
-- Name: disciplines pk_disciplines; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.disciplines
    ADD CONSTRAINT pk_disciplines PRIMARY KEY (discipline_id);


--
-- TOC entry 5076 (class 2606 OID 19143)
-- Name: education_programs pk_education_programs; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.education_programs
    ADD CONSTRAINT pk_education_programs PRIMARY KEY (program_id);


--
-- TOC entry 5090 (class 2606 OID 19205)
-- Name: semesters pk_semesters; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.semesters
    ADD CONSTRAINT pk_semesters PRIMARY KEY (semester_id);


--
-- TOC entry 5168 (class 2606 OID 19669)
-- Name: segment_access segment_access_pkey; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment_access
    ADD CONSTRAINT segment_access_pkey PRIMARY KEY (actor_id, segment_id);


--
-- TOC entry 5162 (class 2606 OID 19655)
-- Name: segment_actors segment_actors_login_role_key; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment_actors
    ADD CONSTRAINT segment_actors_login_role_key UNIQUE (login_role);


--
-- TOC entry 5164 (class 2606 OID 19657)
-- Name: segment_actors segment_actors_person_id_key; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment_actors
    ADD CONSTRAINT segment_actors_person_id_key UNIQUE (person_id);


--
-- TOC entry 5166 (class 2606 OID 19653)
-- Name: segment_actors segment_actors_pkey; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment_actors
    ADD CONSTRAINT segment_actors_pkey PRIMARY KEY (actor_id);


--
-- TOC entry 5156 (class 2606 OID 19551)
-- Name: segment segment_department_id_key; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment
    ADD CONSTRAINT segment_department_id_key UNIQUE (department_id);


--
-- TOC entry 5158 (class 2606 OID 19547)
-- Name: segment segment_pkey; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment
    ADD CONSTRAINT segment_pkey PRIMARY KEY (segment_id);


--
-- TOC entry 5160 (class 2606 OID 19549)
-- Name: segment segment_segment_code_key; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment
    ADD CONSTRAINT segment_segment_code_key UNIQUE (segment_code);


--
-- TOC entry 5083 (class 2606 OID 19164)
-- Name: academic_groups uq_academic_groups_code; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.academic_groups
    ADD CONSTRAINT uq_academic_groups_code UNIQUE (group_code);


--
-- TOC entry 5071 (class 2606 OID 19129)
-- Name: departments uq_departments_code; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.departments
    ADD CONSTRAINT uq_departments_code UNIQUE (department_code);


--
-- TOC entry 5073 (class 2606 OID 19131)
-- Name: departments uq_departments_name; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.departments
    ADD CONSTRAINT uq_departments_name UNIQUE (department_name);


--
-- TOC entry 5088 (class 2606 OID 19186)
-- Name: disciplines uq_disciplines_code; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.disciplines
    ADD CONSTRAINT uq_disciplines_code UNIQUE (discipline_code);


--
-- TOC entry 5078 (class 2606 OID 19145)
-- Name: education_programs uq_education_programs_code; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.education_programs
    ADD CONSTRAINT uq_education_programs_code UNIQUE (program_code);


--
-- TOC entry 5092 (class 2606 OID 19207)
-- Name: semesters uq_semesters_year_number; Type: CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.semesters
    ADD CONSTRAINT uq_semesters_year_number UNIQUE (academic_year, semester_number);


--
-- TOC entry 5148 (class 2606 OID 19486)
-- Name: ddl_test ddl_test_pkey; Type: CONSTRAINT; Schema: stg; Owner: app_owner
--

ALTER TABLE ONLY stg.ddl_test
    ADD CONSTRAINT ddl_test_pkey PRIMARY KEY (test_id);


--
-- TOC entry 5146 (class 2606 OID 19423)
-- Name: student_import pk_student_import; Type: CONSTRAINT; Schema: stg; Owner: app_owner
--

ALTER TABLE ONLY stg.student_import
    ADD CONSTRAINT pk_student_import PRIMARY KEY (staging_id);


--
-- TOC entry 5152 (class 2606 OID 19519)
-- Name: semester_check_test semester_check_test_pkey; Type: CONSTRAINT; Schema: stg; Owner: postgres
--

ALTER TABLE ONLY stg.semester_check_test
    ADD CONSTRAINT semester_check_test_pkey PRIMARY KEY (test_id);


--
-- TOC entry 5154 (class 2606 OID 19529)
-- Name: semester_trigger_test semester_trigger_test_pkey; Type: CONSTRAINT; Schema: stg; Owner: postgres
--

ALTER TABLE ONLY stg.semester_trigger_test
    ADD CONSTRAINT semester_trigger_test_pkey PRIMARY KEY (test_id);


--
-- TOC entry 5118 (class 1259 OID 19319)
-- Name: idx_course_offerings_discipline_id; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_course_offerings_discipline_id ON app.course_offerings USING btree (discipline_id);


--
-- TOC entry 5119 (class 1259 OID 19321)
-- Name: idx_course_offerings_group_id; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_course_offerings_group_id ON app.course_offerings USING btree (group_id);


--
-- TOC entry 5120 (class 1259 OID 19322)
-- Name: idx_course_offerings_semester_id; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_course_offerings_semester_id ON app.course_offerings USING btree (semester_id);


--
-- TOC entry 5121 (class 1259 OID 19320)
-- Name: idx_course_offerings_teacher_id; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_course_offerings_teacher_id ON app.course_offerings USING btree (teacher_id);


--
-- TOC entry 5128 (class 1259 OID 19348)
-- Name: idx_enrollments_course_offering_id; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_enrollments_course_offering_id ON app.enrollments USING btree (course_offering_id);


--
-- TOC entry 5129 (class 1259 OID 19604)
-- Name: idx_enrollments_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_enrollments_segment ON app.enrollments USING btree (segment_id, student_id);


--
-- TOC entry 5130 (class 1259 OID 19752)
-- Name: idx_enrollments_segment_status; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_enrollments_segment_status ON app.enrollments USING btree (segment_id, status);


--
-- TOC entry 5131 (class 1259 OID 19349)
-- Name: idx_enrollments_student_id; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_enrollments_student_id ON app.enrollments USING btree (student_id);


--
-- TOC entry 5137 (class 1259 OID 19371)
-- Name: idx_grades_enrollment_id; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_grades_enrollment_id ON app.grades USING btree (enrollment_id);


--
-- TOC entry 5138 (class 1259 OID 19605)
-- Name: idx_grades_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_grades_segment ON app.grades USING btree (segment_id, enrollment_id);


--
-- TOC entry 5122 (class 1259 OID 19603)
-- Name: idx_offerings_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_offerings_segment ON app.course_offerings USING btree (segment_id, group_id);


--
-- TOC entry 5097 (class 1259 OID 19600)
-- Name: idx_personal_files_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_personal_files_segment ON app.personal_files USING btree (segment_id, person_id);


--
-- TOC entry 5093 (class 1259 OID 19599)
-- Name: idx_persons_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_persons_segment ON app.persons USING btree (segment_id, person_id);


--
-- TOC entry 5104 (class 1259 OID 19258)
-- Name: idx_students_group_id; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_students_group_id ON app.students USING btree (group_id);


--
-- TOC entry 5105 (class 1259 OID 19601)
-- Name: idx_students_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_students_segment ON app.students USING btree (segment_id, group_id);


--
-- TOC entry 5111 (class 1259 OID 19283)
-- Name: idx_teachers_department_id; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_teachers_department_id ON app.teachers USING btree (department_id);


--
-- TOC entry 5112 (class 1259 OID 19602)
-- Name: idx_teachers_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE INDEX idx_teachers_segment ON app.teachers USING btree (segment_id, department_id);


--
-- TOC entry 5136 (class 1259 OID 19610)
-- Name: ux_enrollments_id_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE UNIQUE INDEX ux_enrollments_id_segment ON app.enrollments USING btree (enrollment_id, segment_id);


--
-- TOC entry 5127 (class 1259 OID 19609)
-- Name: ux_offerings_id_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE UNIQUE INDEX ux_offerings_id_segment ON app.course_offerings USING btree (course_offering_id, segment_id);


--
-- TOC entry 5096 (class 1259 OID 19606)
-- Name: ux_persons_id_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE UNIQUE INDEX ux_persons_id_segment ON app.persons USING btree (person_id, segment_id);


--
-- TOC entry 5110 (class 1259 OID 19607)
-- Name: ux_students_id_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE UNIQUE INDEX ux_students_id_segment ON app.students USING btree (student_id, segment_id);


--
-- TOC entry 5117 (class 1259 OID 19608)
-- Name: ux_teachers_id_segment; Type: INDEX; Schema: app; Owner: app_owner
--

CREATE UNIQUE INDEX ux_teachers_id_segment ON app.teachers USING btree (teacher_id, segment_id);


--
-- TOC entry 5172 (class 1259 OID 19771)
-- Name: idx_row_change_log_archive_changed_at; Type: INDEX; Schema: audit; Owner: postgres
--

CREATE INDEX idx_row_change_log_archive_changed_at ON audit.row_change_log_archive USING btree (changed_at);


--
-- TOC entry 5169 (class 1259 OID 19749)
-- Name: idx_row_change_log_changed_at; Type: INDEX; Schema: audit; Owner: postgres
--

CREATE INDEX idx_row_change_log_changed_at ON audit.row_change_log USING btree (changed_at);


--
-- TOC entry 5079 (class 1259 OID 19170)
-- Name: idx_academic_groups_program_id; Type: INDEX; Schema: ref; Owner: app_owner
--

CREATE INDEX idx_academic_groups_program_id ON ref.academic_groups USING btree (program_id);


--
-- TOC entry 5084 (class 1259 OID 19192)
-- Name: idx_disciplines_department_id; Type: INDEX; Schema: ref; Owner: app_owner
--

CREATE INDEX idx_disciplines_department_id ON ref.disciplines USING btree (department_id);


--
-- TOC entry 5074 (class 1259 OID 19151)
-- Name: idx_education_programs_department_id; Type: INDEX; Schema: ref; Owner: app_owner
--

CREATE INDEX idx_education_programs_department_id ON ref.education_programs USING btree (department_id);


--
-- TOC entry 5212 (class 2620 OID 19401)
-- Name: grades trg_grades_audit; Type: TRIGGER; Schema: app; Owner: app_owner
--

CREATE TRIGGER trg_grades_audit AFTER INSERT OR DELETE OR UPDATE ON app.grades FOR EACH ROW EXECUTE FUNCTION audit.log_change('grade_id');


--
-- TOC entry 5210 (class 2620 OID 19403)
-- Name: personal_files trg_personal_files_audit; Type: TRIGGER; Schema: app; Owner: app_owner
--

CREATE TRIGGER trg_personal_files_audit AFTER INSERT OR DELETE OR UPDATE ON app.personal_files FOR EACH ROW EXECUTE FUNCTION audit.log_change('person_id');


--
-- TOC entry 5213 (class 2620 OID 20486)
-- Name: grades trg_protect_final_grade; Type: TRIGGER; Schema: app; Owner: app_owner
--

CREATE TRIGGER trg_protect_final_grade BEFORE UPDATE OF grade_type ON app.grades FOR EACH ROW EXECUTE FUNCTION app.protect_final_grade();


--
-- TOC entry 5211 (class 2620 OID 19402)
-- Name: students trg_students_audit; Type: TRIGGER; Schema: app; Owner: app_owner
--

CREATE TRIGGER trg_students_audit AFTER INSERT OR DELETE OR UPDATE ON app.students FOR EACH ROW EXECUTE FUNCTION audit.log_change('student_id');


--
-- TOC entry 5214 (class 2620 OID 19531)
-- Name: semester_trigger_test trg_validate_semester; Type: TRIGGER; Schema: stg; Owner: postgres
--

CREATE TRIGGER trg_validate_semester BEFORE INSERT OR UPDATE ON stg.semester_trigger_test FOR EACH ROW EXECUTE FUNCTION stg.validate_semester_trigger();


--
-- TOC entry 5192 (class 2606 OID 19299)
-- Name: course_offerings fk_course_offerings_discipline; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.course_offerings
    ADD CONSTRAINT fk_course_offerings_discipline FOREIGN KEY (discipline_id) REFERENCES ref.disciplines(discipline_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5193 (class 2606 OID 19309)
-- Name: course_offerings fk_course_offerings_group; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.course_offerings
    ADD CONSTRAINT fk_course_offerings_group FOREIGN KEY (group_id) REFERENCES ref.academic_groups(group_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5194 (class 2606 OID 19582)
-- Name: course_offerings fk_course_offerings_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.course_offerings
    ADD CONSTRAINT fk_course_offerings_segment FOREIGN KEY (segment_id) REFERENCES ref.segment(segment_id);


--
-- TOC entry 5195 (class 2606 OID 19314)
-- Name: course_offerings fk_course_offerings_semester; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.course_offerings
    ADD CONSTRAINT fk_course_offerings_semester FOREIGN KEY (semester_id) REFERENCES ref.semesters(semester_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5196 (class 2606 OID 19304)
-- Name: course_offerings fk_course_offerings_teacher; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.course_offerings
    ADD CONSTRAINT fk_course_offerings_teacher FOREIGN KEY (teacher_id) REFERENCES app.teachers(teacher_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5197 (class 2606 OID 19626)
-- Name: course_offerings fk_course_offerings_teacher_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.course_offerings
    ADD CONSTRAINT fk_course_offerings_teacher_segment FOREIGN KEY (teacher_id, segment_id) REFERENCES app.teachers(teacher_id, segment_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5198 (class 2606 OID 19338)
-- Name: enrollments fk_enrollments_course_offering; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.enrollments
    ADD CONSTRAINT fk_enrollments_course_offering FOREIGN KEY (course_offering_id) REFERENCES app.course_offerings(course_offering_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5199 (class 2606 OID 19631)
-- Name: enrollments fk_enrollments_course_offering_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.enrollments
    ADD CONSTRAINT fk_enrollments_course_offering_segment FOREIGN KEY (course_offering_id, segment_id) REFERENCES app.course_offerings(course_offering_id, segment_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5200 (class 2606 OID 19588)
-- Name: enrollments fk_enrollments_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.enrollments
    ADD CONSTRAINT fk_enrollments_segment FOREIGN KEY (segment_id) REFERENCES ref.segment(segment_id);


--
-- TOC entry 5201 (class 2606 OID 19343)
-- Name: enrollments fk_enrollments_student; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.enrollments
    ADD CONSTRAINT fk_enrollments_student FOREIGN KEY (student_id) REFERENCES app.students(student_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5202 (class 2606 OID 19636)
-- Name: enrollments fk_enrollments_student_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.enrollments
    ADD CONSTRAINT fk_enrollments_student_segment FOREIGN KEY (student_id, segment_id) REFERENCES app.students(student_id, segment_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5203 (class 2606 OID 20487)
-- Name: grades fk_grades_enrollment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.grades
    ADD CONSTRAINT fk_grades_enrollment FOREIGN KEY (enrollment_id) REFERENCES app.enrollments(enrollment_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5204 (class 2606 OID 20492)
-- Name: grades fk_grades_enrollment_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.grades
    ADD CONSTRAINT fk_grades_enrollment_segment FOREIGN KEY (enrollment_id, segment_id) REFERENCES app.enrollments(enrollment_id, segment_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5205 (class 2606 OID 19594)
-- Name: grades fk_grades_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.grades
    ADD CONSTRAINT fk_grades_segment FOREIGN KEY (segment_id) REFERENCES ref.segment(segment_id);


--
-- TOC entry 5181 (class 2606 OID 19230)
-- Name: personal_files fk_personal_files_person; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.personal_files
    ADD CONSTRAINT fk_personal_files_person FOREIGN KEY (person_id) REFERENCES app.persons(person_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5182 (class 2606 OID 19611)
-- Name: personal_files fk_personal_files_person_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.personal_files
    ADD CONSTRAINT fk_personal_files_person_segment FOREIGN KEY (person_id, segment_id) REFERENCES app.persons(person_id, segment_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5183 (class 2606 OID 19564)
-- Name: personal_files fk_personal_files_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.personal_files
    ADD CONSTRAINT fk_personal_files_segment FOREIGN KEY (segment_id) REFERENCES ref.segment(segment_id);


--
-- TOC entry 5180 (class 2606 OID 19558)
-- Name: persons fk_persons_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.persons
    ADD CONSTRAINT fk_persons_segment FOREIGN KEY (segment_id) REFERENCES ref.segment(segment_id);


--
-- TOC entry 5184 (class 2606 OID 19253)
-- Name: students fk_students_group; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.students
    ADD CONSTRAINT fk_students_group FOREIGN KEY (group_id) REFERENCES ref.academic_groups(group_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5185 (class 2606 OID 19248)
-- Name: students fk_students_person; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.students
    ADD CONSTRAINT fk_students_person FOREIGN KEY (student_id) REFERENCES app.persons(person_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5186 (class 2606 OID 19616)
-- Name: students fk_students_person_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.students
    ADD CONSTRAINT fk_students_person_segment FOREIGN KEY (student_id, segment_id) REFERENCES app.persons(person_id, segment_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5187 (class 2606 OID 19570)
-- Name: students fk_students_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.students
    ADD CONSTRAINT fk_students_segment FOREIGN KEY (segment_id) REFERENCES ref.segment(segment_id);


--
-- TOC entry 5188 (class 2606 OID 19278)
-- Name: teachers fk_teachers_department; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.teachers
    ADD CONSTRAINT fk_teachers_department FOREIGN KEY (department_id) REFERENCES ref.departments(department_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5189 (class 2606 OID 19273)
-- Name: teachers fk_teachers_person; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.teachers
    ADD CONSTRAINT fk_teachers_person FOREIGN KEY (teacher_id) REFERENCES app.persons(person_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5190 (class 2606 OID 19621)
-- Name: teachers fk_teachers_person_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.teachers
    ADD CONSTRAINT fk_teachers_person_segment FOREIGN KEY (teacher_id, segment_id) REFERENCES app.persons(person_id, segment_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5191 (class 2606 OID 19576)
-- Name: teachers fk_teachers_segment; Type: FK CONSTRAINT; Schema: app; Owner: app_owner
--

ALTER TABLE ONLY app.teachers
    ADD CONSTRAINT fk_teachers_segment FOREIGN KEY (segment_id) REFERENCES ref.segment(segment_id);


--
-- TOC entry 5178 (class 2606 OID 19165)
-- Name: academic_groups fk_academic_groups_program; Type: FK CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.academic_groups
    ADD CONSTRAINT fk_academic_groups_program FOREIGN KEY (program_id) REFERENCES ref.education_programs(program_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5179 (class 2606 OID 19187)
-- Name: disciplines fk_disciplines_department; Type: FK CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.disciplines
    ADD CONSTRAINT fk_disciplines_department FOREIGN KEY (department_id) REFERENCES ref.departments(department_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5177 (class 2606 OID 19146)
-- Name: education_programs fk_education_programs_department; Type: FK CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.education_programs
    ADD CONSTRAINT fk_education_programs_department FOREIGN KEY (department_id) REFERENCES ref.departments(department_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5208 (class 2606 OID 19670)
-- Name: segment_access segment_access_actor_id_fkey; Type: FK CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment_access
    ADD CONSTRAINT segment_access_actor_id_fkey FOREIGN KEY (actor_id) REFERENCES ref.segment_actors(actor_id);


--
-- TOC entry 5209 (class 2606 OID 19675)
-- Name: segment_access segment_access_segment_id_fkey; Type: FK CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment_access
    ADD CONSTRAINT segment_access_segment_id_fkey FOREIGN KEY (segment_id) REFERENCES ref.segment(segment_id);


--
-- TOC entry 5207 (class 2606 OID 19658)
-- Name: segment_actors segment_actors_person_id_fkey; Type: FK CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment_actors
    ADD CONSTRAINT segment_actors_person_id_fkey FOREIGN KEY (person_id) REFERENCES app.persons(person_id);


--
-- TOC entry 5206 (class 2606 OID 19552)
-- Name: segment segment_department_id_fkey; Type: FK CONSTRAINT; Schema: ref; Owner: app_owner
--

ALTER TABLE ONLY ref.segment
    ADD CONSTRAINT segment_department_id_fkey FOREIGN KEY (department_id) REFERENCES ref.departments(department_id);


--
-- TOC entry 5368 (class 0 OID 19285)
-- Dependencies: 240
-- Name: course_offerings; Type: ROW SECURITY; Schema: app; Owner: app_owner
--

ALTER TABLE app.course_offerings ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5369 (class 0 OID 19324)
-- Dependencies: 242
-- Name: enrollments; Type: ROW SECURITY; Schema: app; Owner: app_owner
--

ALTER TABLE app.enrollments ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5407 (class 3256 OID 19716)
-- Name: enrollments enrollments_auditor_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY enrollments_auditor_select ON app.enrollments FOR SELECT TO auditor USING ((CURRENT_USER = 'auditor'::name));


--
-- TOC entry 5413 (class 3256 OID 19722)
-- Name: enrollments enrollments_owner_insert; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY enrollments_owner_insert ON app.enrollments FOR INSERT TO app_owner WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5412 (class 3256 OID 19721)
-- Name: enrollments enrollments_owner_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY enrollments_owner_select ON app.enrollments FOR SELECT TO app_owner USING (app.segment_allowed(segment_id));


--
-- TOC entry 5392 (class 3256 OID 19701)
-- Name: enrollments enrollments_segment_delete; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY enrollments_segment_delete ON app.enrollments FOR DELETE TO app_writer USING (app.segment_allowed(segment_id));


--
-- TOC entry 5390 (class 3256 OID 19699)
-- Name: enrollments enrollments_segment_insert; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY enrollments_segment_insert ON app.enrollments FOR INSERT TO app_writer WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5377 (class 3256 OID 19686)
-- Name: enrollments enrollments_segment_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY enrollments_segment_select ON app.enrollments FOR SELECT TO app_reader, app_writer, student_access, teacher_access USING (app.segment_allowed(segment_id));


--
-- TOC entry 5391 (class 3256 OID 19700)
-- Name: enrollments enrollments_segment_update; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY enrollments_segment_update ON app.enrollments FOR UPDATE TO app_writer USING (app.segment_allowed(segment_id)) WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5370 (class 0 OID 19351)
-- Dependencies: 244
-- Name: grades; Type: ROW SECURITY; Schema: app; Owner: app_owner
--

ALTER TABLE app.grades ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5401 (class 3256 OID 19710)
-- Name: grades grades_auditor_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY grades_auditor_select ON app.grades FOR SELECT TO auditor USING ((CURRENT_USER = 'auditor'::name));


--
-- TOC entry 5415 (class 3256 OID 20460)
-- Name: grades grades_function_owner_delete; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY grades_function_owner_delete ON app.grades FOR DELETE TO grade_function_owner USING ((app.segment_allowed(segment_id) AND ((grade_type)::text <> 'final'::text) AND app.temp_privilege_allowed('delete_grade'::text)));


--
-- TOC entry 5414 (class 3256 OID 20459)
-- Name: grades grades_function_owner_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY grades_function_owner_select ON app.grades FOR SELECT TO grade_function_owner USING (app.segment_allowed(segment_id));


--
-- TOC entry 5397 (class 3256 OID 19706)
-- Name: grades grades_segment_restrict; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY grades_segment_restrict ON app.grades AS RESTRICTIVE USING (((CURRENT_USER = 'auditor'::name) OR app.segment_allowed(segment_id))) WITH CHECK (((CURRENT_USER = 'auditor'::name) OR app.segment_allowed(segment_id)));


--
-- TOC entry 5399 (class 3256 OID 19708)
-- Name: grades grades_segment_test_insert; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY grades_segment_test_insert ON app.grades FOR INSERT TO app_writer WITH CHECK (((SESSION_USER = 'test_writer'::name) AND app.segment_allowed(segment_id)));


--
-- TOC entry 5398 (class 3256 OID 19707)
-- Name: grades grades_segment_test_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY grades_segment_test_select ON app.grades FOR SELECT TO app_reader, app_writer USING (((SESSION_USER = ANY (ARRAY['test_reader'::name, 'test_writer'::name])) AND app.segment_allowed(segment_id)));


--
-- TOC entry 5400 (class 3256 OID 19709)
-- Name: grades grades_segment_test_update; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY grades_segment_test_update ON app.grades FOR UPDATE TO app_writer USING (((SESSION_USER = 'test_writer'::name) AND app.segment_allowed(segment_id))) WITH CHECK (((SESSION_USER = 'test_writer'::name) AND app.segment_allowed(segment_id)));


--
-- TOC entry 5372 (class 3256 OID 19460)
-- Name: grades grades_student_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY grades_student_select ON app.grades FOR SELECT TO student_access USING ((EXISTS ( SELECT 1
   FROM (app.enrollments e
     JOIN app.students s ON ((s.student_id = e.student_id)))
  WHERE ((e.enrollment_id = grades.enrollment_id) AND ((s.student_number)::text = 'ST-2023-001'::text) AND (SESSION_USER = 'student_sokolov'::name)))));


--
-- TOC entry 5371 (class 3256 OID 19458)
-- Name: grades grades_teacher_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY grades_teacher_select ON app.grades FOR SELECT TO teacher_access USING ((EXISTS ( SELECT 1
   FROM ((app.enrollments e
     JOIN app.course_offerings co ON ((co.course_offering_id = e.course_offering_id)))
     JOIN app.teachers t ON ((t.teacher_id = co.teacher_id)))
  WHERE ((e.enrollment_id = grades.enrollment_id) AND ((t.employee_number)::text = 'EMP-001'::text) AND (SESSION_USER = 'teacher_zakharov'::name)))));


--
-- TOC entry 5406 (class 3256 OID 19715)
-- Name: course_offerings offerings_auditor_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY offerings_auditor_select ON app.course_offerings FOR SELECT TO auditor USING ((CURRENT_USER = 'auditor'::name));


--
-- TOC entry 5411 (class 3256 OID 19720)
-- Name: course_offerings offerings_owner_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY offerings_owner_select ON app.course_offerings FOR SELECT TO app_owner USING (app.segment_allowed(segment_id));


--
-- TOC entry 5389 (class 3256 OID 19698)
-- Name: course_offerings offerings_segment_delete; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY offerings_segment_delete ON app.course_offerings FOR DELETE TO app_writer USING (app.segment_allowed(segment_id));


--
-- TOC entry 5387 (class 3256 OID 19696)
-- Name: course_offerings offerings_segment_insert; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY offerings_segment_insert ON app.course_offerings FOR INSERT TO app_writer WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5376 (class 3256 OID 19685)
-- Name: course_offerings offerings_segment_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY offerings_segment_select ON app.course_offerings FOR SELECT TO app_reader, app_writer, student_access, teacher_access USING (app.segment_allowed(segment_id));


--
-- TOC entry 5388 (class 3256 OID 19697)
-- Name: course_offerings offerings_segment_update; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY offerings_segment_update ON app.course_offerings FOR UPDATE TO app_writer USING (app.segment_allowed(segment_id)) WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5365 (class 0 OID 19217)
-- Dependencies: 236
-- Name: personal_files; Type: ROW SECURITY; Schema: app; Owner: app_owner
--

ALTER TABLE app.personal_files ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5403 (class 3256 OID 19712)
-- Name: personal_files personal_files_auditor_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY personal_files_auditor_select ON app.personal_files FOR SELECT TO auditor USING ((CURRENT_USER = 'auditor'::name));


--
-- TOC entry 5396 (class 3256 OID 19705)
-- Name: personal_files personal_files_segment_delete; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY personal_files_segment_delete ON app.personal_files FOR DELETE TO app_owner USING (app.segment_allowed(segment_id));


--
-- TOC entry 5394 (class 3256 OID 19703)
-- Name: personal_files personal_files_segment_insert; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY personal_files_segment_insert ON app.personal_files FOR INSERT TO app_owner WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5393 (class 3256 OID 19702)
-- Name: personal_files personal_files_segment_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY personal_files_segment_select ON app.personal_files FOR SELECT TO app_owner USING (app.segment_allowed(segment_id));


--
-- TOC entry 5395 (class 3256 OID 19704)
-- Name: personal_files personal_files_segment_update; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY personal_files_segment_update ON app.personal_files FOR UPDATE TO app_owner USING (app.segment_allowed(segment_id)) WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5364 (class 0 OID 19209)
-- Dependencies: 235
-- Name: persons; Type: ROW SECURITY; Schema: app; Owner: app_owner
--

ALTER TABLE app.persons ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5402 (class 3256 OID 19711)
-- Name: persons persons_auditor_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY persons_auditor_select ON app.persons FOR SELECT TO auditor USING ((CURRENT_USER = 'auditor'::name));


--
-- TOC entry 5408 (class 3256 OID 19717)
-- Name: persons persons_owner_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY persons_owner_select ON app.persons FOR SELECT TO app_owner USING (app.segment_allowed(segment_id));


--
-- TOC entry 5383 (class 3256 OID 19692)
-- Name: persons persons_segment_delete; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY persons_segment_delete ON app.persons FOR DELETE TO app_writer USING (app.segment_allowed(segment_id));


--
-- TOC entry 5381 (class 3256 OID 19690)
-- Name: persons persons_segment_insert; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY persons_segment_insert ON app.persons FOR INSERT TO app_writer WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5374 (class 3256 OID 19683)
-- Name: persons persons_segment_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY persons_segment_select ON app.persons FOR SELECT TO app_reader, app_writer, student_access, teacher_access USING (app.segment_allowed(segment_id));


--
-- TOC entry 5382 (class 3256 OID 19691)
-- Name: persons persons_segment_update; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY persons_segment_update ON app.persons FOR UPDATE TO app_writer USING (app.segment_allowed(segment_id)) WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5366 (class 0 OID 19235)
-- Dependencies: 237
-- Name: students; Type: ROW SECURITY; Schema: app; Owner: app_owner
--

ALTER TABLE app.students ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5404 (class 3256 OID 19713)
-- Name: students students_auditor_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY students_auditor_select ON app.students FOR SELECT TO auditor USING ((CURRENT_USER = 'auditor'::name));


--
-- TOC entry 5409 (class 3256 OID 19718)
-- Name: students students_owner_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY students_owner_select ON app.students FOR SELECT TO app_owner USING (app.segment_allowed(segment_id));


--
-- TOC entry 5380 (class 3256 OID 19689)
-- Name: students students_segment_delete; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY students_segment_delete ON app.students FOR DELETE TO app_writer USING (app.segment_allowed(segment_id));


--
-- TOC entry 5378 (class 3256 OID 19687)
-- Name: students students_segment_insert; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY students_segment_insert ON app.students FOR INSERT TO app_writer WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5373 (class 3256 OID 19682)
-- Name: students students_segment_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY students_segment_select ON app.students FOR SELECT TO app_reader, app_writer, student_access, teacher_access USING (app.segment_allowed(segment_id));


--
-- TOC entry 5379 (class 3256 OID 19688)
-- Name: students students_segment_update; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY students_segment_update ON app.students FOR UPDATE TO app_writer USING (app.segment_allowed(segment_id)) WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5367 (class 0 OID 19259)
-- Dependencies: 238
-- Name: teachers; Type: ROW SECURITY; Schema: app; Owner: app_owner
--

ALTER TABLE app.teachers ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5405 (class 3256 OID 19714)
-- Name: teachers teachers_auditor_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY teachers_auditor_select ON app.teachers FOR SELECT TO auditor USING ((CURRENT_USER = 'auditor'::name));


--
-- TOC entry 5410 (class 3256 OID 19719)
-- Name: teachers teachers_owner_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY teachers_owner_select ON app.teachers FOR SELECT TO app_owner USING (app.segment_allowed(segment_id));


--
-- TOC entry 5386 (class 3256 OID 19695)
-- Name: teachers teachers_segment_delete; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY teachers_segment_delete ON app.teachers FOR DELETE TO app_writer USING (app.segment_allowed(segment_id));


--
-- TOC entry 5384 (class 3256 OID 19693)
-- Name: teachers teachers_segment_insert; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY teachers_segment_insert ON app.teachers FOR INSERT TO app_writer WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5375 (class 3256 OID 19684)
-- Name: teachers teachers_segment_select; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY teachers_segment_select ON app.teachers FOR SELECT TO app_reader, app_writer, student_access, teacher_access USING (app.segment_allowed(segment_id));


--
-- TOC entry 5385 (class 3256 OID 19694)
-- Name: teachers teachers_segment_update; Type: POLICY; Schema: app; Owner: app_owner
--

CREATE POLICY teachers_segment_update ON app.teachers FOR UPDATE TO app_writer USING (app.segment_allowed(segment_id)) WITH CHECK (app.segment_allowed(segment_id));


--
-- TOC entry 5468 (class 0 OID 0)
-- Dependencies: 5466
-- Name: DATABASE "L1"; Type: ACL; Schema: -; Owner: postgres
--

REVOKE CONNECT,TEMPORARY ON DATABASE "L1" FROM PUBLIC;
GRANT CONNECT ON DATABASE "L1" TO test_reader;
GRANT CONNECT ON DATABASE "L1" TO test_writer;
GRANT CONNECT ON DATABASE "L1" TO test_auditor;
GRANT CONNECT ON DATABASE "L1" TO test_ddl_admin;
GRANT CONNECT ON DATABASE "L1" TO test_dml_admin;
GRANT CONNECT ON DATABASE "L1" TO test_security_admin;
GRANT CONNECT ON DATABASE "L1" TO student_sokolov;
GRANT CONNECT ON DATABASE "L1" TO teacher_zakharov;


--
-- TOC entry 5469 (class 0 OID 0)
-- Dependencies: 10
-- Name: SCHEMA app; Type: ACL; Schema: -; Owner: app_owner
--

GRANT USAGE ON SCHEMA app TO app_reader;
GRANT USAGE ON SCHEMA app TO dml_admin;
GRANT USAGE ON SCHEMA app TO grade_function_owner;
GRANT USAGE ON SCHEMA app TO auditor;


--
-- TOC entry 5470 (class 0 OID 0)
-- Dependencies: 9
-- Name: SCHEMA audit; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA audit TO auditor;
GRANT USAGE ON SCHEMA audit TO app_owner;
GRANT USAGE ON SCHEMA audit TO grade_function_owner;


--
-- TOC entry 5471 (class 0 OID 0)
-- Dependencies: 7
-- Name: SCHEMA ref; Type: ACL; Schema: -; Owner: app_owner
--

GRANT USAGE ON SCHEMA ref TO app_reader;
GRANT USAGE ON SCHEMA ref TO dml_admin;


--
-- TOC entry 5472 (class 0 OID 0)
-- Dependencies: 8
-- Name: SCHEMA stg; Type: ACL; Schema: -; Owner: app_owner
--

GRANT USAGE ON SCHEMA stg TO dml_admin;


--
-- TOC entry 5474 (class 0 OID 0)
-- Dependencies: 325
-- Name: FUNCTION delete_grade(p_grade_id bigint); Type: ACL; Schema: app; Owner: grade_function_owner
--

REVOKE ALL ON FUNCTION app.delete_grade(p_grade_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION app.delete_grade(p_grade_id bigint) TO app_writer;


--
-- TOC entry 5475 (class 0 OID 0)
-- Dependencies: 327
-- Name: FUNCTION enroll_student(p_student_id bigint, p_course_offering_id bigint); Type: ACL; Schema: app; Owner: app_owner
--

REVOKE ALL ON FUNCTION app.enroll_student(p_student_id bigint, p_course_offering_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION app.enroll_student(p_student_id bigint, p_course_offering_id bigint) TO app_writer;


--
-- TOC entry 5476 (class 0 OID 0)
-- Dependencies: 323
-- Name: FUNCTION protect_final_grade(); Type: ACL; Schema: app; Owner: app_owner
--

REVOKE ALL ON FUNCTION app.protect_final_grade() FROM PUBLIC;


--
-- TOC entry 5477 (class 0 OID 0)
-- Dependencies: 329
-- Name: FUNCTION request_temp_privilege(operation_name text, duration_min integer); Type: ACL; Schema: app; Owner: postgres
--

REVOKE ALL ON FUNCTION app.request_temp_privilege(operation_name text, duration_min integer) FROM PUBLIC;
GRANT ALL ON FUNCTION app.request_temp_privilege(operation_name text, duration_min integer) TO app_writer;


--
-- TOC entry 5478 (class 0 OID 0)
-- Dependencies: 321
-- Name: FUNCTION segment_allowed(p_segment_id bigint); Type: ACL; Schema: app; Owner: app_owner
--

REVOKE ALL ON FUNCTION app.segment_allowed(p_segment_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION app.segment_allowed(p_segment_id bigint) TO app_reader;
GRANT ALL ON FUNCTION app.segment_allowed(p_segment_id bigint) TO app_writer;
GRANT ALL ON FUNCTION app.segment_allowed(p_segment_id bigint) TO grade_function_owner;
GRANT ALL ON FUNCTION app.segment_allowed(p_segment_id bigint) TO auditor;


--
-- TOC entry 5479 (class 0 OID 0)
-- Dependencies: 326
-- Name: FUNCTION set_session_ctx(p_segment_id bigint, p_actor_id bigint); Type: ACL; Schema: app; Owner: app_owner
--

REVOKE ALL ON FUNCTION app.set_session_ctx(p_segment_id bigint, p_actor_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION app.set_session_ctx(p_segment_id bigint, p_actor_id bigint) TO app_reader;
GRANT ALL ON FUNCTION app.set_session_ctx(p_segment_id bigint, p_actor_id bigint) TO app_writer;


--
-- TOC entry 5480 (class 0 OID 0)
-- Dependencies: 330
-- Name: FUNCTION temp_privilege_allowed(operation_name text); Type: ACL; Schema: app; Owner: postgres
--

REVOKE ALL ON FUNCTION app.temp_privilege_allowed(operation_name text) FROM PUBLIC;
GRANT ALL ON FUNCTION app.temp_privilege_allowed(operation_name text) TO app_writer;
GRANT ALL ON FUNCTION app.temp_privilege_allowed(operation_name text) TO grade_function_owner;


--
-- TOC entry 5481 (class 0 OID 0)
-- Dependencies: 322
-- Name: FUNCTION update_person_contacts(p_person_id bigint, p_phone text, p_email text); Type: ACL; Schema: app; Owner: app_owner
--

REVOKE ALL ON FUNCTION app.update_person_contacts(p_person_id bigint, p_phone text, p_email text) FROM PUBLIC;
GRANT ALL ON FUNCTION app.update_person_contacts(p_person_id bigint, p_phone text, p_email text) TO app_writer;


--
-- TOC entry 5482 (class 0 OID 0)
-- Dependencies: 328
-- Name: FUNCTION backup_audit_logs(days_interval integer); Type: ACL; Schema: audit; Owner: postgres
--

REVOKE ALL ON FUNCTION audit.backup_audit_logs(days_interval integer) FROM PUBLIC;
GRANT ALL ON FUNCTION audit.backup_audit_logs(days_interval integer) TO security_admin;


--
-- TOC entry 5483 (class 0 OID 0)
-- Dependencies: 332
-- Name: FUNCTION log_change(); Type: ACL; Schema: audit; Owner: postgres
--

REVOKE ALL ON FUNCTION audit.log_change() FROM PUBLIC;


--
-- TOC entry 5484 (class 0 OID 0)
-- Dependencies: 324
-- Name: FUNCTION log_function_call(p_function_name text, p_caller_role text, p_input_params jsonb, p_success boolean, p_error_message text); Type: ACL; Schema: audit; Owner: postgres
--

REVOKE ALL ON FUNCTION audit.log_function_call(p_function_name text, p_caller_role text, p_input_params jsonb, p_success boolean, p_error_message text) FROM PUBLIC;
GRANT ALL ON FUNCTION audit.log_function_call(p_function_name text, p_caller_role text, p_input_params jsonb, p_success boolean, p_error_message text) TO app_owner;
GRANT ALL ON FUNCTION audit.log_function_call(p_function_name text, p_caller_role text, p_input_params jsonb, p_success boolean, p_error_message text) TO grade_function_owner;


--
-- TOC entry 5485 (class 0 OID 0)
-- Dependencies: 308
-- Name: FUNCTION log_login(); Type: ACL; Schema: audit; Owner: postgres
--

REVOKE ALL ON FUNCTION audit.log_login() FROM PUBLIC;


--
-- TOC entry 5486 (class 0 OID 0)
-- Dependencies: 331
-- Name: FUNCTION mask_sensitive_data(p_data jsonb); Type: ACL; Schema: audit; Owner: postgres
--

REVOKE ALL ON FUNCTION audit.mask_sensitive_data(p_data jsonb) FROM PUBLIC;


--
-- TOC entry 5487 (class 0 OID 0)
-- Dependencies: 333
-- Name: FUNCTION sanitize_error_message(p_message text); Type: ACL; Schema: audit; Owner: postgres
--

REVOKE ALL ON FUNCTION audit.sanitize_error_message(p_message text) FROM PUBLIC;


--
-- TOC entry 5492 (class 0 OID 0)
-- Dependencies: 237
-- Name: TABLE students; Type: ACL; Schema: app; Owner: app_owner
--

GRANT SELECT ON TABLE app.students TO app_reader;
GRANT INSERT,UPDATE ON TABLE app.students TO app_writer;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE app.students TO dml_admin;
GRANT SELECT ON TABLE app.students TO auditor;


--
-- TOC entry 5493 (class 0 OID 0)
-- Dependencies: 264
-- Name: TABLE active_students_view; Type: ACL; Schema: app; Owner: app_owner
--

GRANT SELECT ON TABLE app.active_students_view TO app_reader;
GRANT SELECT ON TABLE app.active_students_view TO app_writer;


--
-- TOC entry 5494 (class 0 OID 0)
-- Dependencies: 264 5493
-- Name: COLUMN active_students_view.student_number; Type: ACL; Schema: app; Owner: app_owner
--

GRANT UPDATE(student_number) ON TABLE app.active_students_view TO app_writer;


--
-- TOC entry 5495 (class 0 OID 0)
-- Dependencies: 264 5493
-- Name: COLUMN active_students_view.status; Type: ACL; Schema: app; Owner: app_owner
--

GRANT UPDATE(status) ON TABLE app.active_students_view TO app_writer;


--
-- TOC entry 5498 (class 0 OID 0)
-- Dependencies: 240
-- Name: TABLE course_offerings; Type: ACL; Schema: app; Owner: app_owner
--

GRANT SELECT ON TABLE app.course_offerings TO app_reader;
GRANT INSERT,UPDATE ON TABLE app.course_offerings TO app_writer;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE app.course_offerings TO dml_admin;
GRANT SELECT ON TABLE app.course_offerings TO auditor;


--
-- TOC entry 5499 (class 0 OID 0)
-- Dependencies: 239
-- Name: SEQUENCE course_offerings_course_offering_id_seq; Type: ACL; Schema: app; Owner: app_owner
--

GRANT USAGE ON SEQUENCE app.course_offerings_course_offering_id_seq TO app_writer;
GRANT SELECT,USAGE ON SEQUENCE app.course_offerings_course_offering_id_seq TO dml_admin;


--
-- TOC entry 5503 (class 0 OID 0)
-- Dependencies: 242
-- Name: TABLE enrollments; Type: ACL; Schema: app; Owner: app_owner
--

GRANT SELECT ON TABLE app.enrollments TO app_reader;
GRANT UPDATE ON TABLE app.enrollments TO app_writer;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE app.enrollments TO dml_admin;
GRANT SELECT ON TABLE app.enrollments TO auditor;


--
-- TOC entry 5504 (class 0 OID 0)
-- Dependencies: 241
-- Name: SEQUENCE enrollments_enrollment_id_seq; Type: ACL; Schema: app; Owner: app_owner
--

GRANT USAGE ON SEQUENCE app.enrollments_enrollment_id_seq TO app_writer;
GRANT SELECT,USAGE ON SEQUENCE app.enrollments_enrollment_id_seq TO dml_admin;


--
-- TOC entry 5510 (class 0 OID 0)
-- Dependencies: 244
-- Name: TABLE grades; Type: ACL; Schema: app; Owner: app_owner
--

GRANT SELECT ON TABLE app.grades TO app_reader;
GRANT INSERT,UPDATE ON TABLE app.grades TO app_writer;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE app.grades TO dml_admin;
GRANT SELECT,DELETE ON TABLE app.grades TO grade_function_owner;
GRANT SELECT ON TABLE app.grades TO auditor;


--
-- TOC entry 5511 (class 0 OID 0)
-- Dependencies: 265
-- Name: TABLE grade_summary_view; Type: ACL; Schema: app; Owner: app_owner
--

GRANT SELECT ON TABLE app.grade_summary_view TO app_reader;
GRANT SELECT ON TABLE app.grade_summary_view TO app_writer;
GRANT SELECT ON TABLE app.grade_summary_view TO auditor;


--
-- TOC entry 5512 (class 0 OID 0)
-- Dependencies: 243
-- Name: SEQUENCE grades_grade_id_seq; Type: ACL; Schema: app; Owner: app_owner
--

GRANT USAGE ON SEQUENCE app.grades_grade_id_seq TO app_writer;
GRANT SELECT,USAGE ON SEQUENCE app.grades_grade_id_seq TO dml_admin;


--
-- TOC entry 5521 (class 0 OID 0)
-- Dependencies: 236
-- Name: TABLE personal_files; Type: ACL; Schema: app; Owner: app_owner
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE app.personal_files TO dml_admin;
GRANT SELECT ON TABLE app.personal_files TO auditor;


--
-- TOC entry 5526 (class 0 OID 0)
-- Dependencies: 235
-- Name: TABLE persons; Type: ACL; Schema: app; Owner: app_owner
--

GRANT SELECT ON TABLE app.persons TO app_reader;
GRANT INSERT,UPDATE ON TABLE app.persons TO app_writer;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE app.persons TO dml_admin;
GRANT SELECT ON TABLE app.persons TO auditor;


--
-- TOC entry 5527 (class 0 OID 0)
-- Dependencies: 234
-- Name: SEQUENCE persons_person_id_seq; Type: ACL; Schema: app; Owner: app_owner
--

GRANT USAGE ON SEQUENCE app.persons_person_id_seq TO app_writer;
GRANT SELECT,USAGE ON SEQUENCE app.persons_person_id_seq TO dml_admin;


--
-- TOC entry 5533 (class 0 OID 0)
-- Dependencies: 238
-- Name: TABLE teachers; Type: ACL; Schema: app; Owner: app_owner
--

GRANT SELECT ON TABLE app.teachers TO app_reader;
GRANT INSERT,UPDATE ON TABLE app.teachers TO app_writer;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE app.teachers TO dml_admin;
GRANT SELECT ON TABLE app.teachers TO auditor;


--
-- TOC entry 5538 (class 0 OID 0)
-- Dependencies: 248
-- Name: TABLE change_log; Type: ACL; Schema: audit; Owner: postgres
--

GRANT SELECT ON TABLE audit.change_log TO auditor;


--
-- TOC entry 5539 (class 0 OID 0)
-- Dependencies: 254
-- Name: TABLE function_calls; Type: ACL; Schema: audit; Owner: postgres
--

GRANT SELECT ON TABLE audit.function_calls TO auditor;


--
-- TOC entry 5544 (class 0 OID 0)
-- Dependencies: 246
-- Name: TABLE login_log; Type: ACL; Schema: audit; Owner: postgres
--

GRANT SELECT ON TABLE audit.login_log TO auditor;


--
-- TOC entry 5545 (class 0 OID 0)
-- Dependencies: 267
-- Name: TABLE row_change_log; Type: ACL; Schema: audit; Owner: postgres
--

GRANT SELECT ON TABLE audit.row_change_log TO auditor;


--
-- TOC entry 5546 (class 0 OID 0)
-- Dependencies: 268
-- Name: TABLE row_change_log_archive; Type: ACL; Schema: audit; Owner: postgres
--

GRANT SELECT ON TABLE audit.row_change_log_archive TO auditor;


--
-- TOC entry 5547 (class 0 OID 0)
-- Dependencies: 270
-- Name: TABLE temp_access_log; Type: ACL; Schema: audit; Owner: postgres
--

GRANT SELECT ON TABLE audit.temp_access_log TO auditor;


--
-- TOC entry 5551 (class 0 OID 0)
-- Dependencies: 229
-- Name: TABLE academic_groups; Type: ACL; Schema: ref; Owner: app_owner
--

GRANT SELECT ON TABLE ref.academic_groups TO app_reader;
GRANT SELECT ON TABLE ref.academic_groups TO dml_admin;


--
-- TOC entry 5553 (class 0 OID 0)
-- Dependencies: 225
-- Name: TABLE departments; Type: ACL; Schema: ref; Owner: app_owner
--

GRANT SELECT ON TABLE ref.departments TO app_reader;
GRANT SELECT ON TABLE ref.departments TO dml_admin;


--
-- TOC entry 5557 (class 0 OID 0)
-- Dependencies: 231
-- Name: TABLE disciplines; Type: ACL; Schema: ref; Owner: app_owner
--

GRANT SELECT ON TABLE ref.disciplines TO app_reader;
GRANT SELECT ON TABLE ref.disciplines TO dml_admin;


--
-- TOC entry 5560 (class 0 OID 0)
-- Dependencies: 227
-- Name: TABLE education_programs; Type: ACL; Schema: ref; Owner: app_owner
--

GRANT SELECT ON TABLE ref.education_programs TO app_reader;
GRANT SELECT ON TABLE ref.education_programs TO dml_admin;


--
-- TOC entry 5564 (class 0 OID 0)
-- Dependencies: 233
-- Name: TABLE semesters; Type: ACL; Schema: ref; Owner: app_owner
--

GRANT SELECT ON TABLE ref.semesters TO app_reader;
GRANT SELECT ON TABLE ref.semesters TO dml_admin;


--
-- TOC entry 5568 (class 0 OID 0)
-- Dependencies: 250
-- Name: TABLE student_import; Type: ACL; Schema: stg; Owner: app_owner
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE stg.student_import TO dml_admin;


--
-- TOC entry 5569 (class 0 OID 0)
-- Dependencies: 249
-- Name: SEQUENCE student_import_staging_id_seq; Type: ACL; Schema: stg; Owner: app_owner
--

GRANT SELECT,USAGE ON SEQUENCE stg.student_import_staging_id_seq TO dml_admin;


--
-- TOC entry 2232 (class 826 OID 20503)
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: -; Owner: app_owner
--

ALTER DEFAULT PRIVILEGES FOR ROLE app_owner REVOKE ALL ON FUNCTIONS FROM PUBLIC;


--
-- TOC entry 2233 (class 826 OID 20504)
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: -; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres REVOKE ALL ON FUNCTIONS FROM PUBLIC;


--
-- TOC entry 5038 (class 3466 OID 19405)
-- Name: trg_log_user_login; Type: EVENT TRIGGER; Schema: -; Owner: postgres
--

CREATE EVENT TRIGGER trg_log_user_login ON login
   EXECUTE FUNCTION audit.log_login();

ALTER EVENT TRIGGER trg_log_user_login ENABLE ALWAYS;


ALTER EVENT TRIGGER trg_log_user_login OWNER TO postgres;

-- Completed on 2026-12-02 11:58:47

--
-- PostgreSQL database dump complete
--

\unrestrict 10z06HAwgdDMFFS3G149b5xTjeKcOFXl5LWTMS1tQhlBonXIpWHIkx5JIrhnMvk

