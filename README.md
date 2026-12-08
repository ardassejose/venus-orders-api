# Getting Started

Este guia apresenta as instruções para inicializar e executar este projeto **Spring Boot (4.2.0) com Gradle** localmente no **Linux** e no **Windows**, além da arquitetura do sistema e documentações de referência.

---

## 📋 Pré-requisitos Locais

* **Java JDK 21** (ou superior compatível) instalado e configurado na variável de ambiente `JAVA_HOME`.
* **Acesso à internet** na primeira execução para que o *Gradle Wrapper* baixe a distribuição do Gradle e as dependências do projeto.
* *(Opcional)* Banco de dados local ou Docker caso o ambiente utilize persistência via Spring Data JPA e Liquibase fora de memória.

> 💡 **Nota:** Não é necessário instalar o Gradle globalmente na máquina. Utilize sempre os scripts do **Gradle Wrapper** (`./gradlew` ou `.\gradlew.bat`) incluídos na raiz do repositório.

---

## 🚀 Como Inicializar e Rodar Localmente

### 1. Clonar o repositório e acessar a pasta

```bash
git clone <URL_DO_REPOSITORIO>
cd <PASTA_DO_PROJETO>
```

### 2. Executar a aplicação

#### 🐧 Linux / macOS (Bash/Zsh)

```bash
# Garante permissão de execução ao wrapper (necessário apenas na primeira vez)
chmod +x gradlew

# Compila e inicia a aplicação Spring Boot
./gradlew bootRun
```

#### 🪟 Windows (PowerShell ou CMD)

```powershell
# Compila e inicia a aplicação Spring Boot
.\gradlew.bat bootRun
```

> 🔧 **Dica de Perfil Local:** Caso utilize um arquivo `application-local.properties` ou `application-local.yml` para configurações locais (banco de dados, chaves de API, etc.), inicie passando o perfil ativo:
> * **Linux:** `./gradlew bootRun --args='--spring.profiles.active=local'`
> * **Windows:** `.\gradlew.bat bootRun --args="--spring.profiles.active=local"`

---

## 🛠️ Comandos Úteis do Gradle

| Ação | Linux / macOS | Windows |
| :--- | :--- | :--- |
| **Iniciar a aplicação** | `./gradlew bootRun` | `.\gradlew.bat bootRun` |
| **Compilar e executar testes** | `./gradlew build` | `.\gradlew.bat build` |
| **Executar apenas os testes** | `./gradlew test` | `.\gradlew.bat test` |
| **Gerar o `.jar` executável** | `./gradlew bootJar` | `.\gradlew.bat bootJar` |
| **Gerar imagem OCI (Docker)** | `./gradlew bootBuildImage` | `.\gradlew.bat bootBuildImage` |
| **Limpar builds anteriores** | `./gradlew clean` | `.\gradlew.bat clean` |

---

### Architectural Design

![img.png](img.png)

---

### Reference Documentation

For further reference, please consider the following sections:

- [Official Gradle documentation](https://docs.gradle.org)
- [Spring Boot Gradle Plugin Reference Guide](https://docs.spring.io/spring-boot/4.2.0/gradle-plugin)
- [Create an OCI image](https://docs.spring.io/spring-boot/4.2.0/gradle-plugin/packaging-oci-image.html)
- [Spring Boot Actuator](https://docs.spring.io/spring-boot/4.2.0/reference/actuator/index.html)
- [Resilience4J](https://docs.spring.io/spring-cloud-circuitbreaker/reference/spring-cloud-circuitbreaker-resilience4j.html)
- [Spring Data JPA](https://docs.spring.io/spring-boot/4.2.0/reference/data/sql.html#data.sql.jpa-and-spring-data)
- [Datadog](https://docs.spring.io/spring-boot/4.2.0/reference/actuator/metrics.html#actuator.metrics.export.datadog)
- [Liquibase Migration](https://docs.spring.io/spring-boot/4.2.0/how-to/data-initialization.html#howto.data-initialization.migration-tool.liquibase)
- [Spring REST Docs](https://docs.spring.io/spring-restdocs/docs/current/reference/htmlsingle/)
- [Spring Web](https://docs.spring.io/spring-boot/4.2.0/reference/web/servlet.html)

### Guides

The following guides illustrate how to use some features concretely:

- [Building a RESTful Web Service with Spring Boot Actuator](https://spring.io/guides/gs/actuator-service/)
- [Accessing Data with JPA](https://spring.io/guides/gs/accessing-data-jpa/)
- [Building a RESTful Web Service](https://spring.io/guides/gs/rest-service/)
- [Serving Web Content with Spring MVC](https://spring.io/guides/gs/serving-web-content/)
- [Building REST services with Spring](https://spring.io/guides/tutorials/rest/)

### Additional Links

These additional references should also help you:

- [Gradle Build Scans – insights for your project's build](https://scans.gradle.com#gradle)
