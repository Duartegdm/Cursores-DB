----------- CURSORES ----------- 
DECLARE
    CURSOR c_funcionarios IS
    SELECT
        nome
    FROM
        funcionarios;
BEGIN
    OPEN c_funcionarios;
LOOP
    FETCH c_funcionarios INTO v_nome; --> tá selecionando linha a linha, o fetch guarda o resultado da linha na variavel
    EXIT WHEN c_funcionario%notfound; --> condição explicita pro cursor parar de iterar, pode ser uma condição qualquer
    dbms_output.put_line('O nome do Funcionario é:' || v_nome);
END LOOP;

CLOSE c_funcionarios;

end;

------------------------------
DECLARE
    v_id NUMBER := &VALOR; --> vc manipula o cursor conforme a necessidade, não é 8 ou 80. Da pra usar tudo que ja fizemos até agora, manipulando linha a linha
BEGIN
    FOR x IN (
        SELECT
            nome
        FROM
            funcionarios
        WHERE
            id = v_id
    ) LOOP
        dbms_output.put_line
        ('O nome do Funcionario é: ' || x.nome);
    END LOOP;
END;    

