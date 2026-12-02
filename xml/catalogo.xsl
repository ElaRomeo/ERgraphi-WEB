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
                <table>
                    <caption>Catálogo de productos ER Graphi</caption>

                    <thead>
                        <tr>
                            <th scope="col">Producto</th>
                            <th scope="col">Categoría</th>
                            <th scope="col">Precio RD$</th>
                        </tr>
                    </thead>

                    <tbody>
                        <xsl:for-each select="catalogo/producto">
                            <tr>
                                <td><xsl:value-of select="nombre"/></td>
                                <td><xsl:value-of select="categoria"/></td>
                                <td><xsl:value-of select="precio"/></td>
                            </tr>
                        </xsl:for-each>
                    </tbody>
                </table>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>