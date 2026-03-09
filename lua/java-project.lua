-- function to generate basic java application
-- Maps to a key :JP used in the terminal that will prompt for type of project to create
-- Either Java program, Maven, or Spring
local M = {}

local function prompt(msg)
    vim.cmd("echohl Question")
    local user_input = vim.fn.input(msg .. ": ")
    vim.cmd("echohl None")
    return vim.fn.trim(user_input)
end

function M.new_project()
    local project_type = prompt("Project type (java/maven/spring)")
    local project_name = prompt("Project name")
    local home = os.getenv("HOME")
    local project_dir = prompt("Enter project_dir ('java' or 'learn_java')")
    local project_path = home .. "/projects/" .. project_dir .. "/" .. project_name
    vim.fn.mkdir(project_path, "p")

    if project_type == "java" then
        -- Create directory structure
        vim.fn.mkdir(project_path .. "/src", "p")
        vim.fn.mkdir(project_path .. "/test", "p")
        vim.fn.mkdir(project_path .. "/lib", "p")
        vim.fn.mkdir(project_path .. "/bin", "p")

        -- Create .project file
        vim.fn.writefile({
            '<?xml version="1.0" encoding="UTF-8"?>',
            "<projectDescription>",
            "    <name>" .. project_name .. "</name>",
            "    <buildSpec>",
            "        <buildCommand>",
            "            <name>org.eclipse.jdt.core.javabuilder</name>",
            "        </buildCommand>",
            "    </buildSpec>",
            "    <natures>",
            "        <nature>org.eclipse.jdt.core.javanature</nature>",
            "    </natures>",
            "</projectDescription>",
        }, project_path .. "/.project")

        -- Create .classpath file
        vim.fn.writefile({
            '<?xml version="1.0" encoding="UTF-8"?>',
            "<classpath>",
            '    <classpathentry kind="src" path="src"/>',
            '    <classpathentry kind="lib" path="lib"/>',
            '    <classpathentry kind="con" path="org.eclipse.jdt.launching.JRE_CONTAINER"/>',
            '    <classpathentry kind="output" path="bin"/>',
            "</classpath>",
        }, project_path .. "/.classpath")

        -- Create Main.java
        local main_file = project_path .. "/src/Main.java"
        vim.fn.writefile({
            "public class Main {",
            "    public static void main(String[] args) {",
            '        System.out.println("Hello World");',
            "    }",
            "}",
        }, main_file)
        vim.cmd("edit " .. main_file)
    elseif project_type == "maven" then
    -- Maven needs to run in parent directory, not inside project folder
    local parent_dir = home .. "/projects/" .. project_dir
    local current_dir = vim.fn.getcwd()
    vim.fn.chdir(parent_dir)

    vim.fn.system({
        "mvn",
        "archetype:generate",
        "-DgroupId=com.example",
        "-DartifactId=" .. project_name,
        "-DarchetypeArtifactId=maven-archetype-quickstart",
        "-DarchetypeVersion=1.5",
        "-DinteractiveMode=false",
    })

    ------------------------------------------------------------------
    -- Overwrite generated pom.xml with minimal modern version
    ------------------------------------------------------------------
    local pom_path = parent_dir .. "/" .. project_name .. "/pom.xml"

    local minimal_pom = {
        '<project xmlns="http://maven.apache.org/POM/4.0.0"',
        '         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"',
        '         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0',
        '         http://maven.apache.org/xsd/maven-4.0.0.xsd">',
        '',
        '    <modelVersion>4.0.0</modelVersion>',
        '',
        '    <groupId>com.example</groupId>',
        '    <artifactId>' .. project_name .. '</artifactId>',
        '    <version>1.0-SNAPSHOT</version>',
        '',
        '    <properties>',
        '        <maven.compiler.release>17</maven.compiler.release>',
        '        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>',
        '    </properties>',
        '',
        '    <dependencies>',
        '        <dependency>',
        '            <groupId>org.junit.jupiter</groupId>',
        '            <artifactId>junit-jupiter</artifactId>',
        '            <version>5.11.0</version>',
        '            <scope>test</scope>',
        '        </dependency>',
        '    </dependencies>',
        '',
        '    <build>',
        '        <plugins>',
        '            <plugin>',
        '                <groupId>org.apache.maven.plugins</groupId>',
        '                <artifactId>maven-surefire-plugin</artifactId>',
        '                <version>3.3.0</version>',
        '            </plugin>',
        '        </plugins>',
        '    </build>',
        '',
        '</project>',
    }

    vim.fn.writefile(minimal_pom, pom_path)
    ------------------------------------------------------------------

    vim.fn.chdir(current_dir)
    elseif project_type == "spring" then
        local parent_dir = home .. "/projects/" .. project_dir
        vim.fn.delete(project_path, "rf")

        local curl_result = vim.fn.system({
            "curl",
            "-s",
            "-f", -- fail on HTTP errors
            "https://start.spring.io/starter.zip",
            "-d",
            "type=maven-project",
            "-d",
            "language=java",
            "-d",
            "bootVersion=3.4.0",
            "-d",
            "baseDir=" .. project_name,
            "-d",
            "groupId=com.example",
            "-d",
            "artifactId=" .. project_name,
            "-d",
            "dependencies=web",
            "-o",
            parent_dir .. "/" .. project_name .. ".zip",
        })

        if vim.v.shell_error ~= 0 then
            print("curl failed: " .. curl_result)
            return
        end

        local unzip_result = vim.fn.system({
            "unzip",
            "-q",
            parent_dir .. "/" .. project_name .. ".zip",
            "-d",
            parent_dir,
        })

        if vim.v.shell_error ~= 0 then
            print("unzip failed: " .. unzip_result)
            return
        end

        vim.fn.delete(parent_dir .. "/" .. project_name .. ".zip")

        -- Correct path: com/example/projectname/ProjectnameApplication.java
        local app_name = project_name:sub(1, 1):upper() .. project_name:sub(2)
        local app_file = project_path
            .. "/src/main/java/com/example/"
            .. project_name
            .. "/"
            .. app_name
            .. "Application.java"

        if vim.fn.filereadable(app_file) == 0 then
            print("Project created but could not find: " .. app_file)
            return
        end

        vim.cmd("edit " .. app_file)
    else
        print("Unknown project type: " .. project_type)
        return
    end

    print("Project " .. project_name .. " created at " .. project_path)
end

return M
