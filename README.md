# recomendacao-musicas-neo4j
# Recomendacao de Musicas com Neo4j

Fiz este projeto para fechar o desafio do Bootcamp Neo4j na DIO. A ideia foi testar se um grafo resolve bem recomendacao de musicas sem depender de varios JOINs.

O que usei:
- Nos: Usuario, Musica, Artista, Genero
- Relacoes: CURTIU, DO_ARTISTA, DO_GENERO

Como rodei:
1. Subi uma base pequena em `data/musicas.csv`.
2. Ajustei o link do arquivo em `consultas.cypher` e executei no Neo4j.
3. Rodei a consulta de recomendacao filtrando o que o usuario ainda nao ouviu.

O que deu errado no caminho:
- Na primeira tentativa, a query devolvia musicas que a propria pessoa ja tinha curtido; resolvi com `WHERE NOT (u)-[:CURTIU]->(rec)`.
- Tive que converter `row.nota` com `toInteger()` porque vinha como texto do CSV.

Evidencias:
- Modelo: `docs/modelo.png`
- Resultado: `docs/resultado.png`

Certificacao da trilha:
Neo4j Certified Professional — https://graphacademy.neo4j.com/c/34868c60-b053-4cfb-b1a6-ee772d8d64f9[cite: 15]
