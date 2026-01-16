<cfcomponent output="false">

    <cfset this.name = "TeamDirectoryApp">
    <cfset this.applicationTimeout = createTimeSpan(1, 0, 0, 0)>

    <cffunction name="onRequestStart" returnType="boolean" output="false">
        
        <cfheader name="Access-Control-Allow-Origin" value="*">
        <cfheader name="Access-Control-Allow-Methods" value="GET, POST, PUT, DELETE, OPTIONS">
        <cfheader name="Access-Control-Allow-Headers" value="Origin, X-Requested-With, Content-Type, Accept">
        
        <cfreturn true>
    </cffunction>

</cfcomponent>