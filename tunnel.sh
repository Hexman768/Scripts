chmod +x scripts/imds_tunnel.sh

# Default MODE=both: starts tunnel and continuously checks tunnel health
./scripts/imds_tunnel.sh

# Only run tunnel loop
MODE=tunnel ./scripts/imds_tunnel.sh

# Only run health checker (assumes tunnel is already running)
MODE=check ./scripts/imds_tunnel.sh

# Override values as needed
REGION_NAME=REGION_NAME \
TARGET_HOST_COMPARTMENT_ID="<compartment_ocid>" \
OCI_REGIONAL_ZTB_BASTION=OCI_REGIONAL_ZTB_BASTION \
SERVICE_ZTB_BASTION_OCID="<bastion_ocid>" \
ANY_WORKER_NODE_IP="<worker_node_private_ip>" \
LOCAL_PORT="8080" \
INTERVAL_SECONDS="30" \
MODE="both" \
scripts/imds_tunnel.sh
