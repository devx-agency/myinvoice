{{/*
Return the proper Docker Image Registry Secret Names
*/}}
{{- define "my-invoice-chart.imagePullSecrets" -}}
{{- include "common.images.renderPullSecrets" (dict "images" (list .Values.image) "context" $) -}}
{{- end -}}

{{/*
 Create the name of the service account to use
 */}}
{{- define "my-invoice-chart.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
    {{ default (include "common.names.fullname" .) .Values.serviceAccount.name }}
{{- else -}}
    {{ default "default" .Values.serviceAccount.name }}
{{- end -}}
{{- end -}}

{{/*
Return config secret name (existing or chart-managed).
*/}}
{{- define "my-invoice-chart.configSecretName" -}}
{{- if .Values.config.existingSecret -}}
{{ .Values.config.existingSecret }}
{{- else -}}
{{ printf "%s-config" (include "common.names.fullname" .) }}
{{- end -}}
{{- end -}}
