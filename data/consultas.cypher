// Carga simples da base de exemplo
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/WallacyOliveira/recomendacao-musicas-neo4j/main/data/musicas.csv' AS row
MERGE (u:Usuario {nome: row.usuario})
MERGE (a:Artista {nome: row.artista})
MERGE (g:Genero {nome: row.genero})
MERGE (m:Musica {titulo: row.titulo})
MERGE (m)-[:DO_ARTISTA]->(a)
MERGE (m)-[:DO_GENERO]->(g)
MERGE (u)-[c:CURTIU]->(m)
SET c.nota = toInteger(row.nota);

// Recomendacao por genero curtido que o usuario ainda nao ouviu
MATCH (u:Usuario {nome: 'Ana'})-[:CURTIU]->(:Musica)-[:DO_GENERO]->(g:Genero)<-[:DO_GENERO]-(rec:Musica)
WHERE NOT (u)-[:CURTIU]->(rec)
RETURN DISTINCT rec.titulo AS musica, g.nome AS genero;
