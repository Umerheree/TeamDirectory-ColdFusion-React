<cfcomponent displayname="EmployeeService" rest="true" restpath="/employees">

    <cffunction name="getEmployees" 
                access="remote" 
                httpmethod="GET" 
                returntype="query" 
                produces="application/json" 
                output="false" 
                restpath="/get">
        
        <cfquery name="employeeData" datasource="TeamDirectoryDS">
            SELECT ID, FirstName, LastName, Role
            FROM Employees
        </cfquery>

        <cfreturn employeeData>
    </cffunction>

</cfcomponent>