# POC OpenShift GitOps

Deployment automático de https://github.com/fpachecog/poc-openshift usando Tekton Pipelines.

## 🚀 Setup

```bash
chmod +x setup.sh
./setup.sh
```

## 🔗 Configurar Webhook

El setup te dará una URL. Configúrala en GitHub:

1. Ve a: https://github.com/fpachecog/poc-openshift/settings/hooks
2. Add webhook
3. **Payload URL:** La URL del setup
4. **Content type:** application/json  
5. **Secret:** webhook-secret-123
6. **Events:** Push events
7. **Active:** ✅

## 🔄 Uso

Push a master → Pipeline automático → App desplegada

```bash
# Ver pipelines
oc get pipelineruns

# Ver app
oc get route poc-openshift
```

## 📁 Archivos

- `pipelines/pipeline.yaml` - Pipeline principal
- `pipelines/trigger.yaml` - Webhook trigger  
- `pipelines/postgresql.yaml` - Base de datos + Secret
- `setup.sh` - Configuración automática

## 🔒 Seguridad

Credenciales de PostgreSQL almacenadas en Secret:
```bash
# Ver secret (valores en base64)
oc get secret postgresql-secret -o yaml

# Cambiar password
echo -n "nueva-password" | base64
oc patch secret postgresql-secret -p '{"data":{"password":"bnVldmEtcGFzc3dvcmQ="}}'
```

## 🎯 Flujo

1. Push a `master` en poc-openshift
2. GitHub webhook → OpenShift
3. Tekton pipeline: clone → build → deploy
4. App actualizada automáticamente

Solo funciona en rama **master**.