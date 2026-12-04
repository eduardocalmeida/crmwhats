@echo off
rem ======================================================================
rem  Kit Dossie HTI - ferramenta OPCIONAL para montar e zipar o dossie.
rem  O que faz:
rem    1. cria a pasta DOSSIE_HTI_SETOR_NOME_AAAAMMDD na Area de Trabalho,
rem       com as 5 subpastas;
rem    2. se voce quiser, copia pastas de codigos para 2_CODIGOS, sem
rem       senhas, certificados, planilhas, venv, .git e arquivos grandes;
rem    3. procura arquivos e trechos que podem ser senhas ou chaves;
rem    4. gera o .zip da pasta, ao lado dela.
rem  Nao baixa nada, nao envia nada pela internet e nao altera nenhum
rem  arquivo fora da pasta do dossie. Os originais ficam onde estao.
rem ======================================================================
setlocal EnableExtensions DisableDelayedExpansion
title Dossie HTI - montar e zipar

cls
echo ==============================================================
echo   DOSSIE HTI - montar a pasta, copiar codigos e gerar o zip
echo ==============================================================
echo.
echo Nada e enviado pela internet. Os arquivos originais nao sao alterados.
echo Para sair a qualquer momento, feche esta janela.
echo.

rem ---------- Area de Trabalho, inclusive quando esta no OneDrive ----------
set "DESKTOP="
for /f "usebackq delims=" %%D in (`powershell -NoProfile -Command "[Environment]::GetFolderPath('Desktop')"`) do set "DESKTOP=%%D"
if not defined DESKTOP set "DESKTOP=%USERPROFILE%\Desktop"
if not exist "%DESKTOP%\" set "DESKTOP=%USERPROFILE%\Desktop"
if not exist "%DESKTOP%\" set "DESKTOP=%USERPROFILE%"

rem ---------- Data no formato AAAAMMDD ----------
set "HOJE="
for /f "usebackq delims=" %%T in (`powershell -NoProfile -Command "Get-Date -Format yyyyMMdd"`) do set "HOJE=%%T"
if not defined HOJE set "HOJE=%date:~6,4%%date:~3,2%%date:~0,2%"
echo %HOJE%| findstr /r /x "[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]" >nul
if errorlevel 1 set "HOJE=SEMDATA"

rem ---------- Setor ----------
:pedir_setor
echo Digite o seu SETOR, sem acentos e sem espacos.
echo Exemplos: IMPORTACAO, EXPORTACAO, DESPACHO, LOGISTICA, FINANCEIRO, COMERCIAL, FISCAL, ADM
set "SETOR="
set /p "SETOR=Setor: "
if not defined SETOR goto pedir_setor
set "SETOR=%SETOR:"=%"
if not defined SETOR goto pedir_setor
set "SETOR=%SETOR: =-%"
call :maiusculas SETOR
echo.

rem ---------- Nome ----------
:pedir_nome
echo Digite o seu NOME-SOBRENOME, sem acentos, com hifen no lugar do espaco.
echo Exemplo: MARIA-SOUZA
set "NOME="
set /p "NOME=Nome: "
if not defined NOME goto pedir_nome
set "NOME=%NOME:"=%"
if not defined NOME goto pedir_nome
set "NOME=%NOME: =-%"
call :maiusculas NOME
echo.

rem ---------- Pasta do dossie ----------
set "PASTA=DOSSIE_HTI_%SETOR%_%NOME%_%HOJE%"
set "DESTINO=%DESKTOP%\%PASTA%"
if not exist "%DESTINO%\" mkdir "%DESTINO%"
if not exist "%DESTINO%\" goto erro_pasta
for %%S in (1_DOSSIE_MD 2_CODIGOS 3_ANEXOS 4_PROJETOS_CLAUDE 5_SKILLS) do if not exist "%DESTINO%\%%S\" mkdir "%DESTINO%\%%S"
if not exist "%DESTINO%\1_DOSSIE_MD\LEIA-ME.txt" call :leia_dossie "%DESTINO%\1_DOSSIE_MD\LEIA-ME.txt"
if not exist "%DESTINO%\2_CODIGOS\LEIA-ME.txt" call :leia_codigos "%DESTINO%\2_CODIGOS\LEIA-ME.txt"
if not exist "%DESTINO%\3_ANEXOS\LEIA-ME.txt" call :leia_anexos "%DESTINO%\3_ANEXOS\LEIA-ME.txt"
if not exist "%DESTINO%\4_PROJETOS_CLAUDE\LEIA-ME.txt" call :leia_projetos "%DESTINO%\4_PROJETOS_CLAUDE\LEIA-ME.txt"
if not exist "%DESTINO%\5_SKILLS\LEIA-ME.txt" call :leia_skills "%DESTINO%\5_SKILLS\LEIA-ME.txt"

echo Pasta do dossie pronta:
echo   "%DESTINO%"
echo.
start "" explorer "%DESTINO%"

rem ---------- Copia opcional de codigos ----------
:copiar_codigos
echo --------------------------------------------------------------
choice /c SN /n /m "Quer copiar uma pasta de codigos para 2_CODIGOS? Tecle S ou N: "
if errorlevel 2 goto preencher
echo.
echo Arraste a pasta dos codigos para dentro desta janela e tecle Enter.
echo Ou cole o caminho, por exemplo C:\Users\voce\Documents\scripts
set "ORIGEM="
set /p "ORIGEM=Pasta: "
if not defined ORIGEM goto copiar_codigos
set "ORIGEM=%ORIGEM:"=%"
if not defined ORIGEM goto copiar_codigos
if "%ORIGEM:~-1%"=="\" set "ORIGEM=%ORIGEM:~0,-1%"
if "%ORIGEM:~3,1%"=="" goto origem_ampla
if /i "%ORIGEM%"=="%USERPROFILE%" goto origem_ampla
if /i "%ORIGEM%"=="%DESKTOP%" goto origem_ampla
if /i "%ORIGEM%"=="%DESTINO%" goto origem_ampla
if not exist "%ORIGEM%\" goto origem_invalida
for %%F in ("%ORIGEM%") do set "NOMEORIGEM=%%~nxF"
set "FONTE=%ORIGEM%"
if exist "%ORIGEM%\_DOSSIE_HTI\" call :perguntar_limpa
echo.
echo Copiando... planilhas, PDFs, e-mails, bancos de dados, certificados, .env, venv,
echo .git e arquivos acima de 20 MB ficam de fora.
robocopy "%FONTE%" "%DESTINO%\2_CODIGOS\%NOMEORIGEM%" /E /R:0 /W:0 /NFL /NDL /NJH /NP /MAX:20000000 /XD venv .venv env __pycache__ .git .claude node_modules dist build .idea .pytest_cache "%DESTINO%" /XF .env *.env *.pfx *.p12 *.pem *.key *.kdbx *.log *.pyc credentials*.json token*.json *.xlsx *.xls *.xlsm *.xlsb *.pdf *.msg *.eml *.zip *.7z *.rar *.db *.sqlite *.sqlite3 *.mdb *.accdb
if errorlevel 8 echo ATENCAO: parte da copia falhou. Confira a pasta 2_CODIGOS.
echo.
echo Copiado para "2_CODIGOS\%NOMEORIGEM%"
echo Se alguma planilha ou PDF for modelo necessario, coloque a mao em 3_ANEXOS.
echo.
goto copiar_codigos

:origem_ampla
echo.
echo Essa pasta e ampla demais. Escolha a pasta especifica dos seus codigos.
echo.
goto copiar_codigos

:origem_invalida
echo.
echo Pasta nao encontrada. Confira o caminho e tente de novo.
echo.
goto copiar_codigos

rem ---------- Usuario coloca os arquivos ----------
:preencher
echo.
echo --------------------------------------------------------------
echo Agora coloque os seus arquivos nas subpastas, na janela que abriu:
echo   1_DOSSIE_MD        arquivos .md do Prompt A, ou o .zip que o Claude gerou
echo   2_CODIGOS          INVENTARIO_DE_CODIGOS.md e os codigos do Prompt C
echo   3_ANEXOS           modelos e exemplos, sem dados pessoais
echo   4_PROJETOS_CLAUDE  arquivos PROJETO_nome.md do Prompt B
echo   5_SKILLS           DOSSIE_SKILLS.zip do Prompt D, so a copia limpa
echo.
echo Quando terminar, volte aqui e tecle qualquer tecla para verificar e zipar.
pause >nul

rem ---------- Verificacao de seguranca ----------
:verificar
echo.
echo --------------------------------------------------------------
echo Procurando arquivos que podem ter senhas, chaves ou certificados...
set "ACHOU="
for /r "%DESTINO%" %%A in (*.pfx *.p12 *.pem *.key *.kdbx *.env credentials*.json token*.json) do (
  echo   ARQUIVO SENSIVEL: %%A
  set "ACHOU=1"
)
findstr /s /i /m /r /c:"senha *[=:]" /c:"password *[=:]" /c:"passwd *[=:]" /c:"pwd *[=:]" /c:"token *[=:]" /c:"api_key *[=:]" /c:"apikey *[=:]" /c:"secret *[=:]" /c:"BEGIN .*PRIVATE KEY" "%DESTINO%\*.py" "%DESTINO%\*.bat" "%DESTINO%\*.cmd" "%DESTINO%\*.ps1" "%DESTINO%\*.vbs" "%DESTINO%\*.bas" "%DESTINO%\*.sql" "%DESTINO%\*.ini" "%DESTINO%\*.cfg" "%DESTINO%\*.conf" "%DESTINO%\*.json" "%DESTINO%\*.yaml" "%DESTINO%\*.yml" "%DESTINO%\*.xml" "%DESTINO%\*.ipynb" "%DESTINO%\*.txt" "%DESTINO%\*.js" "%DESTINO%\*.ts" "%DESTINO%\*.sh" "%DESTINO%\2_CODIGOS\*.md" "%DESTINO%\5_SKILLS\*.md" > "%TEMP%\dossie_hti_verificacao.txt" 2>nul
for /f "usebackq delims=" %%L in ("%TEMP%\dossie_hti_verificacao.txt") do (
  echo   REVISAR O CONTEUDO: %%L
  set "ACHOU=1"
)
del "%TEMP%\dossie_hti_verificacao.txt" >nul 2>&1
if not defined ACHOU goto verificado
echo.
echo ATENCAO: confira os arquivos acima. Apague da pasta do dossie o que for
echo sensivel, ou troque a senha escrita no codigo por ^<^<REMOVIDO^>^>.
echo A pasta do dossie tem copias: os originais continuam onde estavam.
echo.
choice /c VZ /n /m "Tecle V para verificar de novo ou Z para zipar assim mesmo: "
if errorlevel 2 goto zipar
goto verificar

:verificado
echo   Nada suspeito encontrado. Mesmo assim, revise o que vai enviar.

rem ---------- Zip ----------
:zipar
echo.
echo --------------------------------------------------------------
echo Gerando o zip...
set "ZIP=%DESKTOP%\%PASTA%.zip"
if exist "%ZIP%" del "%ZIP%"
set "HTI_ORIGEM=%DESTINO%"
set "HTI_ZIP=%ZIP%"
powershell -NoProfile -Command "Add-Type -AssemblyName System.IO.Compression.FileSystem; [IO.Compression.ZipFile]::CreateFromDirectory($env:HTI_ORIGEM, $env:HTI_ZIP, [IO.Compression.CompressionLevel]::Optimal, $true)"
if not exist "%ZIP%" goto zip_falhou
set "TAMANHO=0"
for %%Z in ("%ZIP%") do set "TAMANHO=%%~zZ"
set /a "MB=TAMANHO/1048576"
echo.
echo ==============================================================
echo   PRONTO. Zip criado, com cerca de %MB% MB:
echo   "%ZIP%"
echo ==============================================================
if %TAMANHO% GTR 20971520 echo ATENCAO: passou de 20 MB. Tire arquivos grandes ou divida em duas partes.
echo.
echo Agora envie o zip para o local indicado pelo seu gestor e avise que enviou.
start "" explorer /select,"%ZIP%"
goto fim

:zip_falhou
echo.
echo Nao consegui criar o zip. Feche arquivos abertos da pasta e tente de novo,
echo ou zipe pelo botao direito na pasta:
echo   Windows 11: Compactar para, Arquivo ZIP
echo   Windows 10: Enviar para, Pasta compactada
goto fim

:erro_pasta
echo.
echo Nao consegui criar a pasta:
echo   "%DESTINO%"
echo Crie a pasta a mao, seguindo o guia do kit.
goto fim

:fim
echo.
pause
endlocal
exit /b

rem ======================================================================
rem  Sub-rotinas
rem ======================================================================

:perguntar_limpa
echo.
echo Esta pasta tem a _DOSSIE_HTI, criada pelo Prompt C, com o inventario e a copia limpa.
choice /c SN /n /m "Copiar so a _DOSSIE_HTI, que e o recomendado? Tecle S ou N: "
if errorlevel 2 exit /b
set "FONTE=%ORIGEM%\_DOSSIE_HTI"
exit /b

:maiusculas
rem Converte para maiusculas a variavel cujo nome vem em %1.
for %%L in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do call set "%~1=%%%~1:%%L=%%L%%"
exit /b

:leia_dossie
> "%~1" echo 1_DOSSIE_MD - arquivos do Prompt A, dossie mestre.
>>"%~1" echo Coloque aqui os arquivos .md que o Claude gerou, de 00_INDICE.md a 11_PENDENCIAS_E_PERGUNTAS.md,
>>"%~1" echo ou o .zip que ele gerou, do jeito que veio.
>>"%~1" echo Se o Claude escreveu tudo na conversa, salve como DOSSIE_COMPLETO.md no Bloco de Notas, codificacao UTF-8.
>>"%~1" echo Pode apagar este arquivo.
exit /b

:leia_codigos
> "%~1" echo 2_CODIGOS - seus codigos e automacoes, Prompt C.
>>"%~1" echo Coloque aqui o INVENTARIO_DE_CODIGOS.md e a copia dos codigos, uma subpasta por automacao.
>>"%~1" echo Macros do Excel: exporte os modulos como .bas.
>>"%~1" echo Nao coloque senhas, .env, certificados, venv, .git, planilhas com dados reais nem arquivos grandes.
>>"%~1" echo Pode apagar este arquivo.
exit /b

:leia_anexos
> "%~1" echo 3_ANEXOS - modelos e exemplos que ajudam a entender o seu trabalho.
>>"%~1" echo Planilhas-modelo vazias ou com poucas linhas, modelos de e-mail, checklists, manuais, prints de telas.
>>"%~1" echo Nada de dados pessoais, senhas, certificados ou bases inteiras de clientes.
>>"%~1" echo Pode apagar este arquivo.
exit /b

:leia_projetos
> "%~1" echo 4_PROJETOS_CLAUDE - um arquivo PROJETO_nome.md por Projeto do Claude, Prompt B.
>>"%~1" echo Se tiver os arquivos originais de um projeto, crie uma subpasta com o nome dele e copie para la.
>>"%~1" echo Pode apagar este arquivo.
exit /b

:leia_skills
> "%~1" echo 5_SKILLS - suas skills e personalizacoes do Claude, Prompt D.
>>"%~1" echo Coloque aqui o DOSSIE_SKILLS.zip que o Claude gerou, do jeito que veio, ou os arquivos dele.
>>"%~1" echo Nao coloque os arquivos originais baixados em Customize, Skills: vai so a copia limpa que o Claude entregou.
>>"%~1" echo Nao tem skills? Coloque assim mesmo o que o Prompt D gerou.
>>"%~1" echo Pode apagar este arquivo.
exit /b
