#####################################
######### Project Variables #########
#####################################
variable "app" {
  type        = bool
  description = "Deploy Apps"
  default     = false
}

# Project Variable
variable "project" {
  type        = string
  description = "Project Description"
  default     = "nected"
}

# Environment Variable
variable "environment" {
  type        = string
  description = "Project Environment"
  default     = "dev"
}

#####################################
######### Azure Monitoring ##########
#####################################
variable "enable_azure_monitoring" {
  type        = bool
  description = "Enable Log Analytics + Container Insights + alerting on AKS"
  default     = false
}

variable "enable_managed_prometheus" {
  type        = bool
  description = "Enable Azure Monitor managed Prometheus metrics"
  default     = true
}

variable "enable_managed_grafana" {
  type        = bool
  description = "Provision Azure Managed Grafana wired to the Monitor workspace"
  default     = false
}

variable "log_analytics_retention_days" {
  type        = number
  description = "Retention (days) for the Log Analytics workspace"
  default     = 30
}

variable "monitoring_alert_emails" {
  type        = list(string)
  description = "Emails added to the Azure Monitor action group"
  default     = []
}

################################
####### AWS Variables ##########
################################
variable "az_subscription_id" {
  type        = string
  description = "Subscription ID"
  default     = ""
}
# Resource Group Variable
variable "az_resource_group_name" {
  type        = string
  description = "Azure Resource Group Name"
  default     = ""
}

# Hosted Zone Resource Group name
variable "az_hosted_zone_rg" {
  type        = string
  description = "Azure Resource Group Name for Hosted Zone"
  default     = "null"
}

variable "az_hosted_zone" {
  type        = bool
  description = "When false, DNS entry and cert-manager certificate will not be created."
  default     = true

  validation {
    condition     = var.az_key_vault_name != "null" || var.az_hosted_zone == true
    error_message = <<-EOT
      SSL certificate configuration is missing.
      Nected services require a valid SSL certificate, which must be provided via one of:
        - A hosted zone via cert manager (set az_hosted_zone = true, and valid hosted zone with base_domain)
        - An existing Key Vault certificate (set az_key_vault_name, and key_vault_certificate_name)
      Current state: az_key_vault_name is "null" and az_hosted_zone is false — no certificate source defined.
    EOT
  }
}

# SSL key vault
variable "az_key_vault_name" {
  type        = string
  description = "Key Vault Name"
  default     = "null"
}

variable "az_key_vault_certificate_name" {
  type        = string
  description = "Key Vault Secrets name for certificate"
  default     = "null"
}

variable "az_helm_disable_openapi_validation" {
  type        = bool
  description = "Skip client-side OpenAPI validation for Nected helm release on AKS. AKS API server often times out serving OpenAPI after large CRDs (cert-manager, temporal) are installed."
  default     = true
}

######################################
######### App Main Variables #########
######################################
# Nected license pre shared key
# VIDHAAN_PRE_SHARED_KEY is the licence key. Not generated: a random value
# would not be a valid licence. The default is the demo licence the charts
# ship; replace the real one in the vault item <name_prefix>/license (see
# secrets.tf), not here.
variable "nected_pre_shared_key" {
  type    = string
  default = "1182d659-8c9b-4541-90ac-8546372c326f"
}

variable "base_domain" {
  type        = string
  description = "base domain"
}

# App Domains Variables
variable "router_domain_prefix" {
  type        = string
  description = "Router Domain Prefix"
  default     = "router"
}

variable "backend_domain_prefix" {
  type        = string
  description = "Backend Domain Prefix"
  default     = "backend"
}

variable "ui_domain_prefix" {
  type        = string
  description = "UI Domain prefix"
  default     = "ui"
}

# Nected app env configuration variables
variable "console_user_email" {
  type        = string
  description = "Console User Email"
  default     = "dev@nected.ai"
}

variable "console_user_password" {
  type        = string
  description = "Console User Password"
  default     = null
}

####################################
####### Network Variables ##########
####################################
variable "az_existing_subnets" {
  description = "Map of subnet names to existing subnet IDs. If provided, the existing subnet will be used instead of creating a new one."
  type        = map(string)
  default     = {}
}

variable "az_existing_network_name" {
  description = "Name of an existing Network(VPC/Vnet) to use. If empty, a new VNet/VPC will be created."
  type        = string
  default     = ""
}

variable "network_address_space" {
  type        = string
  description = "The address space of the Network(VPC/Vnet)"
  default     = "10.50.0.0/16"
}

variable "az_private_subnets" {
  description = "List of subnet roles that should have private endpoint configured. Not required for existing vnet"
  type        = list(string)
  default     = ["psql", "redis", "private"]
}

###################################
###### Kubernetes Variables #######
###################################
variable "k8s_version" {
  type    = string
  default = "1.33"
}

variable "k8s_node_count" {
  type    = number
  default = 2
}

variable "k8s_min_node_count" {
  type    = number
  default = 2
}

variable "k8s_max_node_count" {
  type    = number
  default = 5
}

variable "allowed_k8s_cidrs" {
  type        = list(string)
  description = "Allowed CIDRS"
  default     = ["0.0.0.0/0"]
}

variable "aks_vm_size" {
  type        = string
  description = "AKS VM Size"
  default     = "Standard_D4ds_v5"
}
variable "aks_private_cluster_enabled" {
  type        = bool
  description = "Enable private cluster for Kubernetes. When true, the API server is only accessible from within the Network. Change to true only if you're connected via VPN or a jump box in the Network"
  default     = false
}

variable "aks_zones" {
  type        = list(string)
  description = "Availability Zones for the AKS default node pool. Leave empty ([]) in regions without zone support, e.g. South India (southindia). Use [\"1\",\"2\",\"3\"] in zone-capable regions like Central India."
  default     = []
}

###################################
########### AppGW Variables #######
###################################
variable "agic_internal" {
  type        = bool
  description = "Application gateway Internal or Public"
  default     = false
}

variable "allowed_lb_cidrs" {
  type        = list(string)
  description = "Allowed CIDRS"
  default     = ["0.0.0.0/0"]
}

# Application Gateway SKU Configuration
variable "appgw_sku_name" {
  type        = string
  description = "The SKU name of the Application Gateway"
  default     = "Standard_v2"
}

variable "appgw_sku_tier" {
  type        = string
  description = "The SKU tier of the Application Gateway"
  default     = "Standard_v2"
}

variable "appgw_capacity" {
  type        = number
  description = "The capacity (instance count) of the Application Gateway"
  default     = 2
}

# Autoscaling Configuration
variable "enable_autoscaling" {
  type        = bool
  description = "Enable autoscaling for Application Gateway"
  default     = true
}

variable "appgw_min_capacity" {
  type        = number
  description = "Minimum capacity for autoscaling"
  default     = 2
}

variable "appgw_max_capacity" {
  type        = number
  description = "Maximum capacity for autoscaling"
  default     = 10
}

# Health Probe Configuration
variable "health_probe_path" {
  type        = string
  description = "Path for health probe"
  default     = "/"
}

variable "health_probe_host" {
  type        = string
  description = "Host header for health probe"
  default     = ""
}

# WAF Configuration
variable "enable_waf" {
  type        = bool
  description = "Enable Web Application Firewall"
  default     = false
}

variable "waf_mode" {
  type        = string
  description = "WAF mode: Detection or Prevention"
  default     = "Detection"
}

variable "waf_rule_set_version" {
  type        = string
  description = "WAF rule set version"
  default     = "3.2"
}


variable "waf_custom_rules" {
  type = list(object({
    name      = string
    priority  = number
    rule_type = string
    action    = string
    match_conditions = list(object({
      match_variables = list(object({
        variable_name = string
        selector      = optional(string)
      }))
      operator           = string
      negation_condition = optional(bool, false)
      match_values       = list(string)
    }))
  }))
  description = "List of WAF custom rules for the Application Gateway"
  default     = []
}


###################################
####### Postgresql Variables ######
###################################
variable "pg_version" {
  type        = number
  description = "Posgresql Version"
  default     = 17
}

variable "pg_admin_user" {
  type        = string
  description = "Posgresql Admin User"
  default     = "postgres"
}

variable "pg_admin_passwd" {
  type        = string
  description = "Posgresql Admin Password"
  default     = null
}

variable "pg_backup_retention" {
  type        = number
  description = "Posgresql Backup retention in days"
  default     = 7
}

variable "az_pg_disk_size" {
  type        = number
  description = "Posgresql Disk Size"
  default     = 262144
}

variable "az_pg_sku_name" {
  type        = string
  description = "Posgresql SKU Name"
  default     = "GP_Standard_D4ds_v5"
}

###################################
########## Redis Cache ############
###################################
variable "use_managed_cache" {
  type        = bool
  description = "Azure Provided managed redis, if set false redis will be installed in aks cluster"
  default     = false
}

variable "az_redis_sku" {
  type        = string
  description = "Azure Managed Redis SKU (e.g. Balanced_B0, Balanced_B1, MemoryOptimized_M10)"
  default     = "Balanced_B0"
}

#######################################
####### ElasticSearch Variables #######
#######################################
variable "elasticsearch_version" {
  type        = string
  description = "Elasticsearch Version"
  default     = "8.12.0"
}

variable "elasticsearch_vm_size" {
  type        = string
  description = "Elasticsearch VM Size"
  default     = "Standard_D2ds_v4"
}

variable "elasticsearch_admin_username" {
  type        = string
  description = "Elasticsearch Admin Username"
  default     = "elastic"
}

variable "elasticsearch_admin_password" {
  type        = string
  description = "Elasticsearch admin password. null = generate."
  default     = null
  sensitive   = true
}

variable "elasticsearch_os_disk_size_gb" {
  type        = number
  description = "ElasticSearch OS Disk size"
  default     = 256
}

###############################################
# Cassandra Variables
###############################################
variable "cassandra_node_count" {
  description = "Cassandra Node Count"
  type        = number
  default     = 0

  validation {
    condition     = contains([0, 3, 5, 7], var.cassandra_node_count)
    error_message = "Valid values for cassandra_node_count are (0, 3, 5, 7)."
  }
}

variable "cassandra_data_disk_size_gb" {
  description = "Size of data disk per Cassandra node in GB"
  type        = number
  default     = 256
}

variable "az_cassandra_vm_size" {
  description = "Azure VM SKU for Cassandra nodes. Standard_D4as_v5 = 4 vCPU / 16GB RAM. Use Standard_A4_v2 for strict 4c/8GB (not recommended for prod)."
  type        = string
  default     = "Standard_D4as_v5"
}

variable "cassandra_admin_password" {
  description = "SSH admin password for Cassandra VMs"
  type        = string
  default     = "Cassandra#123"
}

variable "cassandra_admin_username" {
  description = "SSH admin username for Cassandra VMs"
  type        = string
  default     = "cassandra"
}

#######################################
######### Apps Variables ##############
#######################################

variable "namespace" {
  type    = string
  default = "default"
}

# services helm charts versions
variable "temporal_chart_version" {
  type        = string
  description = "Temporal Helm Chart Version"
  default     = "0.54.3"
}

variable "nected_chart_version" {
  type        = string
  description = "Nected Helm Chart Version"
  default     = "0.4.67"
}

variable "datastore_chart_version" {
  type        = string
  description = "Datastore Helm Chart Version"
  default     = "0.1.2"
}

# App resources & autoscaling
# temporal replicas and resources
variable "temporal_task_partitions" {
  type        = number
  description = "Temporal tasks partitions"
  default     = 5
}

variable "temporal_history_shards" {
  type        = number
  description = "Temporal History Shards"
  default     = 512
}

variable "temporal_pods_replicas" {
  description = "Temporal auto scaling and replicas"
  type = object({
    autoscaling  = optional(bool, true)
    history      = optional(number, 2)
    min_frontend = optional(number, 2)
    min_matching = optional(number, 2)
    min_worker   = optional(number, 2)
    max_frontend = optional(number, 4)
    max_matching = optional(number, 4)
    max_worker   = optional(number, 4)
  })
  default = {}
}

variable "temporal_pods_resources" {
  description = "Temporal pods resource requests and limits - limits only applied when set"
  type = object({
    # frontend
    frontend_cpu_request    = optional(string, "200m")
    frontend_memory_request = optional(string, "256Mi")
    frontend_cpu_limit      = optional(string, null)
    frontend_memory_limit   = optional(string, null)
    # history
    history_cpu_request    = optional(string, "512m")
    history_memory_request = optional(string, "1024Mi")
    history_cpu_limit      = optional(string, null)
    history_memory_limit   = optional(string, null)
    # matching
    matching_cpu_request    = optional(string, "200m")
    matching_memory_request = optional(string, "256Mi")
    matching_cpu_limit      = optional(string, null)
    matching_memory_limit   = optional(string, null)
    # worker
    worker_cpu_request    = optional(string, "200m")
    worker_memory_request = optional(string, "256Mi")
    worker_cpu_limit      = optional(string, null)
    worker_memory_limit   = optional(string, null)
    # schema
    schema_job_cpu_request    = optional(string, null)
    schema_job_memory_request = optional(string, null)
    schema_job_cpu_limit      = optional(string, null)
    schema_job_memory_limit   = optional(string, null)
  })
  default = {}
}

# nected resources and replicas
variable "nected_enable_garuda" {
  type    = bool
  default = false
}

variable "nected_pods_resources" {
  description = "Nected pods resource requests and limits - limits only applied when set"
  type = object({
    # konark
    konark_cpu_request    = optional(string, "200m")
    konark_memory_request = optional(string, "256Mi")
    konark_cpu_limit      = optional(string, null)
    konark_memory_limit   = optional(string, null)
    # nalanda
    nalanda_cpu_request    = optional(string, "200m")
    nalanda_memory_request = optional(string, "256Mi")
    nalanda_cpu_limit      = optional(string, null)
    nalanda_memory_limit   = optional(string, null)
    # vidhaan-executer
    executer_cpu_request    = optional(string, "250m")
    executer_memory_request = optional(string, "512Mi")
    executer_cpu_limit      = optional(string, null)
    executer_memory_limit   = optional(string, null)
    # vidhaan-router
    router_cpu_request    = optional(string, "200m")
    router_memory_request = optional(string, "256Mi")
    router_cpu_limit      = optional(string, null)
    router_memory_limit   = optional(string, null)
    # medha
    medha_cpu_request    = optional(string, "500m")
    medha_memory_request = optional(string, "1024Mi")
    medha_cpu_limit      = optional(string, null)
    medha_memory_limit   = optional(string, null)
    # garuda
    garuda_cpu_request    = optional(string, "500m")
    garuda_memory_request = optional(string, "1024Mi")
    garuda_cpu_limit      = optional(string, null)
    garuda_memory_limit   = optional(string, null)
    # setup job
    setup_job_cpu_request    = optional(string, null)
    setup_job_memory_request = optional(string, null)
    setup_job_cpu_limit      = optional(string, null)
    setup_job_memory_limit   = optional(string, null)
    # setup job
    secret_job_cpu_request    = optional(string, null)
    secret_job_memory_request = optional(string, null)
    secret_job_cpu_limit      = optional(string, null)
    secret_job_memory_limit   = optional(string, null)
  })
  default = {}
}

variable "nected_pods_replicas" {
  description = "Nected auto-scaling and replicas"
  type = object({
    autoscaling  = optional(bool, true)
    min_nalanda  = optional(number, 2)
    min_executer = optional(number, 2)
    min_router   = optional(number, 2)
    min_medha    = optional(number, 1)
    min_garuda   = optional(number, 1)
    max_nalanda  = optional(number, 3)
    max_executer = optional(number, 6)
    max_router   = optional(number, 4)
    max_medha    = optional(number, 2)
    max_garuda   = optional(number, 2)
  })
  default = {}
}

variable "nected_env_overrides" {
  type        = map(map(string))
  description = "nalanda services envVars keys"
  default = {
    "konark"  = {}
    "nalanda" = {}
    "vidhaan" = {}
    "medha"   = {}
    "garuda"  = {}
  }
}

variable "nected_existing_secret_name" {
  type        = string
  description = "Nected services env secret name"
  default     = ""
}

variable "nected_common_secret_value" {
  type        = string
  description = "Nected services common secret value"
  default     = ""
}

variable "nected_custom_ca" {
  description = "Custom CA configuration mounted into Nected pods"

  type = object({
    enabled    = optional(bool, false)
    secretName = optional(string, "")

    items = optional(list(object({
      key  = string
      path = string
    })), [])

    includeSystemBundle = optional(bool, true)

    trustBundlePaths = optional(
      list(string),
      [
        "/etc/ssl/certs/ca-certificates.crt",
        "/etc/ssl/cert.pem"
      ]
    )

    defaultMode = optional(string, "0444")

    initContainer = optional(object({
      image           = optional(string, "")
      imagePullPolicy = optional(string, "")

      resources = optional(object({
        requests = optional(object({
          cpu    = optional(string)
          memory = optional(string)
        }), {})

        limits = optional(object({
          cpu    = optional(string)
          memory = optional(string)
        }), {})
      }), {})
    }), {})
  })

  default = {}
}
variable "grant_terraform_vault_access" {
  description = <<-EOT
    Let terraform grant its own identity "Key Vault Secrets Officer" on the
    vault holding the application credentials.

    Needed because the vault is RBAC-mode: subscription Owner/Contributor
    grants nothing over secret values. Set false only when the principal
    running terraform cannot create role assignments, and have the role granted
    out of band instead.
  EOT
  type        = bool
  default     = true
}

variable "secret_manager" {
  description = <<-EOT
    Sync Nected's credentials from Azure Key Vault into a Kubernetes Secret via
    the secretsmanager subchart.

    Terraform creates <name_prefix>-app in the vault and pushes the generated
    credentials into it, adds a federated credential on the shared managed
    identity, and grants it Key Vault access.

    It does NOT create <name_prefix>-encryption-at-rest, and the chart never
    writes to the vault: that item is only a restore source. A generated key
    lives only in the Kubernetes Secret until you copy it out and store it
    there (or pass it as nected_common_secret_value).

    Key Vault secret names allow [a-zA-Z0-9-] only, so name_prefix must not
    contain slashes.
  EOT

  type = object({
    enabled = optional(bool, false)

    name_prefix   = optional(string, "nected-prod")
    target_secret = optional(string, "nected-credential")

    # Vault holding the credentials. Both empty uses the vault
    # modules/azure manages (azurerm_key_vault.ssl_certs_vault, or the vault
    # named by key_vault_name). Set both to use a separate vault, which keeps
    # TLS certificates and application credentials under different scopes.
    key_vault_id = optional(string, null)
    vault_url    = optional(string, "")

    required_keys = optional(list(string), [
      "DB_PASSWORD",
      "MASTER_DB_PASSWORD",
      "REDIS_PASSWORD",
      "ELASTIC_PASSWORD",
      "AES_SECRET",
      "JWT_SECRET",
      "NECTED_USER_PASSWORD",
    ])

    aliases = optional(map(string), {
      MASTER_DB_PASSWORD     = "DB_PASSWORD"
      VIDHAAN_REDIS_PASSWORD = "REDIS_PASSWORD"
    })
    fail_open = optional(bool, true)

    temporal_password_key = optional(string, "MASTER_DB_PASSWORD")
    # The visibility store password. elasticsearch.external forces the
    # visibility store onto the elasticsearch driver, so this is the
    # Elasticsearch/OpenSearch password, not the Postgres one above.
    temporal_elasticsearch_password_key = optional(string, "ELASTIC_PASSWORD")
    service_account_name                = optional(string, "nected-secret-sync")
  })

  default = {}

  validation {
    condition     = (var.secret_manager.key_vault_id == null) == (var.secret_manager.vault_url == "")
    error_message = "Set secret_manager.key_vault_id and vault_url together, or neither: the id is what terraform writes to and the url is what the in-cluster job reads from, so pointing them at different vaults silently splits the secrets."
  }

  validation {
    condition     = can(regex("^[a-zA-Z0-9-]+$", var.secret_manager.name_prefix))
    error_message = "secret_manager.name_prefix must contain only letters, digits and hyphens: Key Vault secret names allow nothing else."
  }
}

# ---------------------------------------------------------------------------
# Generated credentials
#
# Every variable below defaults to null, meaning "generate it". Supply one in
# tfvars to use your own value instead. Nothing ships a default password.
# ---------------------------------------------------------------------------

variable "datastore_password_version" {
  description = <<-EOT
    Bump to rotate the generated Postgres, Elasticsearch and Redis passwords.

    A rolling pod restart is not atomic, so expect a brief window where some
    pods hold the old password.
  EOT
  type        = number
  default     = 1
}

variable "app_password_version" {
  description = <<-EOT
    Bump to rotate the generated JWT secret, console password and default
    vidhaan secret key. Rotating the JWT secret logs every user out.

    AES_SECRET is deliberately NOT covered: changing it makes previously
    encrypted data unreadable.
  EOT
  type        = number
  default     = 1
}

variable "nected_jwt_secret" {
  description = "JWT signing secret. null = generate."
  type        = string
  default     = null
  sensitive   = true
}

variable "nected_aes_secret" {
  description = <<-EOT
    AES secret used to encrypt stored data. null = generate once.

    Treat as immutable: changing it makes anything encrypted under the old
    value unreadable. For an existing environment, pass the value already in
    use rather than letting a new one be generated.
  EOT
  type        = string
  default     = null
  sensitive   = true
}

variable "nected_email_password" {
  description = "SMTP password. null/empty = email disabled."
  type        = string
  default     = null
  sensitive   = true
}

variable "nected_ses_secret_key" {
  description = "AWS_SECRET_KEY for SES, when EMAIL_PROVIDER is ses (valid on Azure too)."
  type        = string
  default     = null
  sensitive   = true
}

