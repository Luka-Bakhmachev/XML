<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="ca">
            <head>
                <meta charset="UTF-8"/>
                <title>Catàleg de Videojocs</title>
                <style>
                    /* Tasca 2: Estructura bàsica i CSS integrat */
                    body {
                        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                        background-color: #12121a;
                        color: #eeeeee;
                        margin: 0;
                        padding: 30px;
                    }
                    
                    h1 {
                        text-align: center;
                        color: #00ffcc;
                        text-transform: uppercase;
                        letter-spacing: 3px;
                        margin-bottom: 40px;
                        font-size: 2.2em;
                    }
                    
                    /* Contenidor Flexbox per a les targetes */
                    .contenidor {
                        display: flex;
                        flex-wrap: wrap;
                        gap: 20px;
                        justify-content: center;
                    }
                    
                    /* Classe .targeta */
                    .targeta {
                        background-color: #1c1c27;
                        border: 1px solid #2d2d3f;
                        border-radius: 12px;
                        padding: 20px;
                        width: 260px;
                        box-shadow: 0 4px 15px rgba(0,0,0,0.4);
                        display: flex;
                        flex-direction: column;
                        justify-content: space-between;
                        transition: transform 0.2s ease, border-color 0.2s ease;
                    }
                    
                    .targeta:hover {
                        transform: translateY(-5px);
                        border-color: #00ffcc;
                    }
                    
                    /* Classe .titol */
                    .titol {
                        font-size: 1.2em;
                        font-weight: bold;
                        color: #ffffff;
                        margin-bottom: 6px;
                    }
                    
                    /* Classe .plataforma */
                    .plataforma {
                        font-size: 0.9em;
                        color: #aaa;
                        margin-bottom: 15px;
                    }
                    
                    /* Classe .punts */
                    .punts {
                        font-size: 1.1em;
                        font-weight: bold;
                        padding: 6px 12px;
                        border-radius: 6px;
                        background-color: #252535;
                        display: inline-block;
                        margin-bottom: 15px;
                    }
                    
                    /* Tasca 4: Classes CSS pels colors de puntuació */
                    .excel·lent { color: #f1c40f; border-left: 4px solid #f1c40f; padding-left: 8px; }
                    .be { color: #2ecc71; border-left: 4px solid #2ecc71; padding-left: 8px; }
                    .regular { color: #e67e22; border-left: 4px solid #e67e22; padding-left: 8px; }
                    .dolent { color: #e74c3c; border-left: 4px solid #e74c3c; padding-left: 8px; }
                    
                    /* Classe .info */
                    .info {
                        font-size: 0.85em;
                        color: #cccccc;
                        border-top: 1px solid #2d2d3f;
                        padding-top: 12px;
                        margin-top: auto;
                    }
                    
                    .info p {
                        margin: 4px 0;
                    }
                    
                    .preu-destacat {
                        color: #00ffcc;
                        font-weight: bold;
                        font-size: 1.05em;
                    }
                </style>
            </head>
            <body>
                
                <h1>🎮 Catàleg de Videojocs</h1>
                
                <div class="contenidor">
                    <xsl:for-each select="videojocs/joc">
                        
                        <xsl:sort select="puntuacio" data-type="number" order="descending"/>
                        
                        <div class="targeta">
                            <div>
                                <div class="titol">
                                    <xsl:value-of select="titol"/>
                                </div>
                                
                                <div class="plataforma">
                                    <xsl:choose>
                                        <xsl:when test="plataforma = 'Nintendo Switch'">🟥 </xsl:when>
                                        <xsl:when test="plataforma = 'PlayStation 5'">🟦 </xsl:when>
                                        <xsl:when test="plataforma = 'Xbox Series X'">🟩 </xsl:when>
                                        <xsl:when test="plataforma = 'PC'">💻 </xsl:when>
                                        <xsl:when test="plataforma = 'Mòbil'">📱 </xsl:when>
                                        <xsl:otherwise>🎮 </xsl:otherwise>
                                    </xsl:choose>
                                    <xsl:value-of select="plataforma"/>
                                </div>
                                
                                <div>
                                    <xsl:attribute name="class">
                                        <xsl:text>punts </xsl:text>
                                        <xsl:choose>
                                            <xsl:when test="puntuacio &gt;= 9">excel·lent</xsl:when>
                                            <xsl:when test="puntuacio &gt;= 7">be</xsl:when>
                                            <xsl:when test="puntuacio &gt;= 5">regular</xsl:when>
                                            <xsl:otherwise>dolent</xsl:otherwise>
                                        </xsl:choose>
                                    </xsl:attribute>
                                    ⭐ <xsl:value-of select="puntuacio"/> / 10
                                </div>
                            </div>
                            
                            <div class="info">
                                <p><strong>Gènere:</strong> <xsl:value-of select="genere"/></p>
                                <p><strong>Any:</strong> <xsl:value-of select="any"/></p>
                                <p class="preu-destacat">
                                    <strong>Preu:</strong> <xsl:value-of select="preu"/> €
                                </p>
                            </div>
                        </div>
                        
                    </xsl:for-each>
                </div>
                
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>