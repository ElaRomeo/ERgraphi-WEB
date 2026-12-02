<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8"/>

    <xsl:template match="/">
        <html lang="es">
            <head>
                <title>Productos</title>
                <link rel="stylesheet" href="../css/estilos.css"/>
            </head>

            <body>

                <div class="catalogo-grid">

                    <xsl:for-each select="catalogo/producto">

                        <article class="tarjeta-producto">

                            <img src="{imagen}" alt="{nombre}"/>

                            <h3>
                                <xsl:value-of select="nombre"/>
                            </h3>

                            <p>
                                <xsl:value-of select="categoria"/>
                            </p>

                            <p class="precio">
                                RD$<xsl:value-of select="precio"/>
                            </p>

                        </article>

                    </xsl:for-each>

                </div>

                <h2>Tabla de precios</h2>

                <table>
                    <thead>
                        <tr>
                            <th scope="col">Producto</th>
                            <th scope="col">Categoría</th>
                            <th scope="col">Precio</th>
                        </tr>
                    </thead>

                    <tbody>
                        <xsl:for-each select="catalogo/producto">
                            <tr>
                                <td><xsl:value-of select="nombre"/></td>
                                <td><xsl:value-of select="categoria"/></td>
                                <td>RD$<xsl:value-of select="precio"/></td>
                            </tr>
                        </xsl:for-each>
                    </tbody>
                </table>

            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>