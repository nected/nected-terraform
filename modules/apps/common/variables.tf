# services helm charts versions
variable "temporal_chart_version" {
  type        = string
  description = "Temporal Helm Chart Version"
  default     = "0.54.7"
}

variable "temporal_cluster_name" {
  type        = string
  description = "Temporal Cluster Name"
  default     = "nected-temporal"
}

variable "temporal_persistant_driver" {
  type        = string
  description = "Temporal Persistant Driver"
  default     = "sql"
}

variable "postgresql_host" {
  type        = string
  description = "Postgresql Host"
}

variable "pg_admin_user" {
  type        = string
  description = "Postgresql DB admin User"
  default     = ""
}

variable "pg_admin_passwd" {
  type        = string
  description = "Postgresql DB admin Password"
  default     = ""
}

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

variable "seed_node_list" {
  type        = list(string)
  description = "Cassandra seed node list"
  default     = []
}

variable "elasticsearch_provider" {
  type        = string
  description = "Elasticsearch Provider"
  default     = "managed"
}

variable "elasticsearch_admin_username" {
  type        = string
  description = "Elasticsearch Admin User"
  default     = ""
}

variable "elasticsearch_admin_password" {
  type        = string
  description = "Elasticsearch Admin Password"
  default     = ""
}

variable "elasticsearch_scheme" {
  type        = string
  description = "Elasticsearch Scheme"
  default     = "http"
}

variable "elasticsearch_port" {
  type        = number
  description = "Elasticsearch/Opensearch port"
  default     = 9200
}

########
variable "nected_chart_version" {
  type        = string
  description = "Nected Helm Chart Version"
  default     = "0.4.70"
}

variable "scheme" {
  type        = string
  description = "Scheme http/https"
  default     = "https"
}

variable "nected_existing_secret_name" {
  type        = string
  description = "Nected services env secret name"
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

variable "nected_common_secret_value" {
  type        = string
  description = "Nected services common secret value"
  default     = ""
}

variable "ingress_use_private" {
  type        = bool
  description = "Private Ingress(Load Balancer)"
  default     = false
}

variable "ingress_annotations" {
  type        = map(any)
  description = "Ingress annotation for load balancer/app gateway"
}
variable "nected_pre_shared_key" {
  type        = string
  description = "Pre-shared key used for authentication between Nected components"
}

variable "console_user_email" {
  type        = string
  description = "Email address for the console user account"
}

variable "console_user_password" {
  type        = string
  description = "Password for the console user account"
}

variable "ui_domain" {
  type        = string
  description = "Domain name for the UI service"
}

variable "backend_domain" {
  type        = string
  description = "Domain name for the backend service"
}

variable "router_domain" {
  type        = string
  description = "Domain name for the router service"
}

variable "use_managed_redis" {
  type        = bool
  description = "Azure Provided managed redis, if set false redis will be installed in aks cluster"
  default     = false
}

variable "redis_tls_enabled" {
  type        = string
  description = "Enable or disable TLS for Redis (expected values: \"true\" or \"false\")"
}

variable "redis_endpoint" {
  type        = string
  description = "Hostname or IP address of the Redis instance"
}

variable "redis_port" {
  type        = string
  description = "Port number on which Redis is accessible"
}

variable "redis_password" {
  type        = string
  description = "Password used to authenticate with Redis"
}

variable "datastore_chart_version" {
  type        = string
  description = "Datastore Helm Chart Version"
  default     = "0.1.2"
}

variable "elasticsearch_ip" {
  type        = string
  description = "ElasticSearch IP"
}

variable "helm_disable_openapi_validation" {
  type        = bool
  description = "Skip client-side OpenAPI validation on the nected helm release. Workaround for K8s API servers that time out serving OpenAPI (commonly AKS after large CRDs are installed)."
  default     = false
}

variable "namespace" {
  type        = string
  default     = "default"
  description = "K8s Namespace"
}

variable "ingress_enabled" {
  type        = bool
  description = "Ingress Enabled"
  default     = true
}

variable "targetgroupbinding_enabled" {
  type        = bool
  description = "Target Group Binding Enabled"
  default     = false
}

variable "aws_tg_arns" {
  type = object({
    ui      = optional(string, "")
    backend = optional(string, "")
    router  = optional(string, "")
  })
  default = {}
}
variable "secret_manager" {
  description = <<-EOT
    Drives the secretsmanager subchart carried by the nected and temporal
    charts: one pre-install job that ensures the encryption-at-rest key exists
    and reads the application credentials into a Kubernetes Secret.

    `provider` selects the vault; it does not switch the job on. With no
    provider the encryption-at-rest key is still generated in-cluster, which is
    what the nected chart's own job used to do.
  EOT

  type = object({
    # false keeps the credentials sync off; the encryption-at-rest key is still
    # managed, because every nected install needs it.
    enabled = optional(bool, false)

    # "" = local only | aws | azure
    provider = optional(string, "")

    # The Kubernetes Secret the job writes and the services read.
    target_secret = optional(string, "nected-credential")

    # Vault items holding the credentials blob, merged in order.
    remote_keys = optional(list(string), [])

    # Verified against the merged payload before anything is written.
    required_keys = optional(list(string), [
      "DB_PASSWORD",
      "MASTER_DB_PASSWORD",
      "REDIS_PASSWORD",
      "ELASTIC_PASSWORD",
      "AES_SECRET",
      "JWT_SECRET",
      "NECTED_USER_PASSWORD",
    ])

    # TARGET = SOURCE. nalanda reads MASTER_DB_PASSWORD, the vidhaan services
    # and medha read DB_PASSWORD, and both are the same Postgres password.
    aliases = optional(map(string), { MASTER_DB_PASSWORD = "DB_PASSWORD" })

    # Vault unreachable on an upgrade: continue when the Secret already exists.
    fail_open = optional(bool, true)

    # ---- encryption-at-rest key ----
    # Base64 of the PEM. Supplying it restores a known key; leaving it empty
    # lets the job restore from the vault or generate one.
    ear_secret_value = optional(string, "")
    # Restore source only. The chart never writes to the vault, so this item is
    # whatever you stored under that name; empty means generate in-cluster.
    ear_remote_key = optional(string, "")

    # Key within the blob that temporal reads as its store password.
    temporal_password_key = optional(string, "MASTER_DB_PASSWORD")

    # Key within the blob that temporal reads as its VISIBILITY store password.
    # elasticsearch.external forces the visibility store onto the elasticsearch
    # driver, so this is the Elasticsearch/OpenSearch password - a different
    # credential from temporal_password_key, which is Postgres.
    temporal_elasticsearch_password_key = optional(string, "ELASTIC_PASSWORD")

    aws_region      = optional(string, "")
    azure_vault_url = optional(string, "")

    service_account_name = optional(string, "nected-secret-sync")
    # EKS Pod Identity needs neither. IRSA -> role_arn. Azure -> client_id.
    service_account_role_arn  = optional(string, "")
    service_account_client_id = optional(string, "")
  })

  default = {}

  validation {
    condition     = contains(["", "aws", "azure"], var.secret_manager.provider)
    error_message = "secret_manager.provider must be empty, \"aws\" or \"azure\"."
  }

  validation {
    condition     = var.secret_manager.enabled == false || var.secret_manager.provider != ""
    error_message = "secret_manager.enabled requires a provider (aws or azure)."
  }

  validation {
    condition     = var.secret_manager.enabled == false || length(var.secret_manager.remote_keys) > 0
    error_message = "secret_manager.enabled requires at least one remote_keys entry."
  }
}
