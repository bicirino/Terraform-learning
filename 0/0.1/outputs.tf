output "caminho_arquivo" { 

    description = "Caminho do arquivo de boas-vindas"
    value = abspath(local_file.boas_vindas.filename)
}