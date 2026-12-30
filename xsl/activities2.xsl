<?xml version="1.0" encoding="UTF-8" ?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fo="http://www.w3.org/1999/XSL/Format" version="1.0">


<!-- Next paths assume current file has been copied to mathbook/user -->
<xsl:import href="./core/pretext-latex.xsl" />

<xsl:output method="text" />

<!-- This makes sure we can match reference numbers to things not included -->

<xsl:template match="*" mode="ref-id">
    <xsl:apply-templates select="." mode="number" />
</xsl:template>

<xsl:template match="*" mode="xref-number">
  <xsl:apply-templates select="." mode="number" />
</xsl:template>

<xsl:template match="activity | exploration">
    <xsl:variable name="true-serial">
        <xsl:apply-templates select="." mode="serial-number"/>
    </xsl:variable>
    <xsl:text>\makeatletter\setcounter{\tcb@cnt@activity}{</xsl:text>
    <xsl:value-of select="$true-serial - 1"/>
    <xsl:text>}\makeatother&#xa;</xsl:text>
    <xsl:apply-imports/>
</xsl:template>

<xsl:template match="activity | exploration">
    <xsl:variable name="true-serial">
        <xsl:apply-templates select="." mode="serial-number"/>
    </xsl:variable>
    <xsl:text>\makeatletter\setcounter{\tcb@cnt@activity}{</xsl:text>
    <xsl:value-of select="$true-serial - 1"/>
    <xsl:text>}\makeatother&#xa;</xsl:text>
    <xsl:apply-imports/>
</xsl:template>


<!-- We pull activities from each introduction -->
<!-- We want to leave the introductions to activities, so we're skipping over them -->
<xsl:template match="introduction[not((parent::activity) | (parent::exploration) | (parent::exercise) | (parent::exercisegroup))]">
    <xsl:apply-templates select="activity"/>
    <xsl:apply-templates select="exploration"/>
</xsl:template>

<!-- We pull activities from each subsection -->
<xsl:template match="subsection">
    <xsl:apply-templates select="activity"/>  
    <xsl:apply-templates select="exploration"/> 
    <xsl:apply-templates select="exercises"/>
</xsl:template>

<xsl:template match="exercises">
    <xsl:text>\subsection*{Practice Problems}</xsl:text>
    <xsl:apply-templates/>
    <xsl:text>\clearpage</xsl:text>
</xsl:template>

<!-- style of the activity boxes -->

<xsl:template match="activity" mode="tcb-style">
    <xsl:text>
        enhanced,
        breakable,
        fonttitle=\large,
        colbacktitle=black!20, 
        colback=white, 
        coltitle=black, 
        colframe=black,
        leftrule=2mm,
        rightrule=0mm,
        titlerule=0mm,
        toprule=0mm,
        bottomrule=0mm,
        sharpish corners,
        after={\clearpage}
    </xsl:text>
</xsl:template>

<xsl:template match="exploration" mode="tcb-style">
    <xsl:text>
        enhanced,
        breakable,
        fonttitle=\large,
        colbacktitle=black!20, 
        colback=white, 
        coltitle=black, 
        colframe=black,
        leftrule=2mm,
        rightrule=0mm,
        titlerule=0mm,
        toprule=0mm,
        bottomrule=0mm,
        sharpish corners,
        after={\clearpage}
    </xsl:text>
</xsl:template>

<xsl:template match="conclusion[not(parent::activity)]"/>
<xsl:template match="acknowledgement"/>
<xsl:template match="fact"/>
<xsl:template match="objectives" />
<!--Exercise groups are not in a subsection, so drop them -->
<!--Drop all the preface-->
<xsl:template match="preface" />
<!--Drop back matter stuff -->
<xsl:template match="backmatter"/>
<xsl:template match="index" />

<!-- Use letter paper and leave one-inch margins all around -->
<xsl:param name="latex.geometry" select="'letterpaper,margin=1in'" />

<xsl:template name="chapter-start-number">
    <xsl:text>\setcounter{chapter}{</xsl:text>
    <xsl:value-of select="$chapter-start + 4" />
    <xsl:text>}&#xa;</xsl:text>
</xsl:template>



<!-- Skip DC1 chapters -->

<xsl:template match="id('ch-Limits')"/>
<xsl:template match="id('ch-Derivatives')"/>
<xsl:template match="id('ch-ImplicitDifferentiation')"/>
<xsl:template match="id('ch-ApplicationsDerivatives')"/>
<xsl:template match="id('ch-AntiderivativesIntegrals')"/>

<!-- Skip DC1 Appendices -->

<xsl:template match="id('app-CarnationLetter')"/>


</xsl:stylesheet>