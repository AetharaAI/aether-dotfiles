## MCPFabric A2A Backend on Flex VM Production Admin Controlled Test First Production Key
* 03-01-2026
* Commands ran on first successful boot before Frontend Conversion

ubuntu@b3-32-flex-us-east-va-1:~/fabric/mcp-modular/Fabric-A2A$ export BASE_URL="http://localhost:8000"
ubuntu@b3-32-flex-us-east-va-1:~/fabric/mcp-modular/Fabric-A2A$ alias jqp='python3 -m json.tool'
ubuntu@b3-32-flex-us-east-va-1:~/fabric/mcp-modular/Fabric-A2A$ curl -sS "$BASE_URL/admin/verify" \
  -H "Authorization: Bearer $FABRIC_ADMIN_KEY" | jqp
{
    "ok": true,
    "method": "master_key",
    "scope": "admin",
    "owner_id": "system"
}
ubuntu@b3-32-flex-us-east-va-1:~/fabric/mcp-modular/Fabric-A2A$ curl -sS -X POST "$BASE_URL/admin/keys" \
  -H "Authorization: Bearer $FABRIC_ADMIN_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "mcpfabric-prod-gateway",
    "owner_id": "mcpfabric-platform",
    "scope": "full",
    "expires_in_days": 365,
    "rate_limit_rpm": 600,
    "allowed_agents": [],
    "test": false,
    "metadata": {
      "environment": "production",
      "managed_by": "admin-runbook"
    }
  }' | jqp
{
    "key": "REDACTED",
    "id": "4541fbe9-9a26-44d3-b169-43d207517778",
    "name": "mcpfabric-prod-gateway",
    "prefix": "REDACTED_FABRIC_KEY_PREFIX",
    "scope": "full",
    "owner_id": "mcpfabric-platform",
    "created_at": "2026-03-02T03:37:51.477729Z",
    "expires_at": "2027-03-02T03:37:51.477703Z",
    "rate_limit_rpm": 600,
    "test": false
}


export FABRIC_CLIENT_KEY="REDACTED"

ubuntu@b3-32-flex-us-east-va-1:~/fabric/mcp-modular/Fabric-A2A$ export FABRIC_CLIENT_KEY="REDACTED"
ubuntu@b3-32-flex-us-east-va-1:~/fabric/mcp-modular/Fabric-A2A$ curl -sS "$BASE_URL/admin/verify" \
  -H "Authorization: Bearer $FABRIC_CLIENT_KEY" | jqp
{
    "ok": true,
    "method": "api_key",
    "key_id": "4541fbe9-9a26-44d3-b169-43d207517778",
    "name": "mcpfabric-prod-gateway",
    "scope": "full",
    "owner_id": "mcpfabric-platform",
    "rate_limit_rpm": 600,
    "expires_at": "2027-03-02T03:37:51.477703+00:00"
}
ubuntu@b3-32-flex-us-east-va-1:~/fabric/mcp-modular/Fabric-A2A$ curl -sS -X POST "$BASE_URL/mcp/call" \
  -H "Authorization: Bearer $FABRIC_CLIENT_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "fabric.tool.math.calculate",
    "arguments": {
      "expression": "2 + 2"
    }
  }' | jqp
{
    "ok": true,
    "result": {
        "result": 4,
        "expression": "2 + 2",
        "type": "int"
    },
    "error": null,
    "trace": {
        "trace_id": "ea9149dd-1c9f-4081-9a97-d4768af124bd",
        "span_id": "2a8cbf5f-50f4-464e-990e-5d925535bd13",
        "parent_span_id": null
    }
}
ubuntu@b3-32-flex-us-east-va-1:~/fabric/mcp-modular/Fabric-A2A$ curl -sS -X POST "$BASE_URL/mcp/call" \
  -H "Authorization: Bearer $FABRIC_CLIENT_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "fabric.message.send",
    "arguments": {
      "to_agent": "percy",
      "from_agent": "orchestrator",
      "message_type": "task",
      "payload": {
        "task_type": "health_check",
        "note": "runbook smoke test"
      },
      "priority": "normal"
    }
  }' | jqp
{
    "message_id": "msg:7749e72a-a2ed-4512-9d32-96db90b64da2",
    "status": "queued",
    "stream_id": "1772423092348-0",
    "timestamp": "2026-03-02T03:44:52.318059",
    "trace": {
        "trace_id": "b984f19e-b255-4f3a-a18c-666c0172f150",
        "span_id": "fe8747d6-6d66-4c0f-88b5-dba963e95b2a",
        "parent_span_id": null
    }
}
ubuntu@b3-32-flex-us-east-va-1:~/fabric/mcp-modular/Fabric-A2A$ curl -sS -X POST "$BASE_URL/mcp/call" \
  -H "Authorization: Bearer $FABRIC_CLIENT_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "fabric.message.queue_status",
    "arguments": {
      "agent_id": "percy"
    }
  }' | jqp
{
    "agent_id": "percy",
    "queue_depth": 1,
    "stream_info": {
        "length": 1,
        "radix_tree_keys": 1,
        "radix_tree_nodes": 2,
        "groups": 0,
        "last_generated_id": "1772423092348-0",
        "first_entry": [
            "1772423092348-0",
            {
                "data": "{\"id\": \"msg:7749e72a-a2ed-4512-9d32-96db90b64da2\", \"from_agent\": \"orchestrator\", \"to_agent\": \"percy\", \"message_type\": \"task\", \"payload\": {\"task_type\": \"health_check\", \"note\": \"runbook smoke test\"}, \"timestamp\": \"2026-03-02T03:44:52.318059\", \"priority\": 2, \"ttl_seconds\": 86400, \"reply_to\": null, \"correlation_id\": \"3fc1ce3a-4228-49de-94a4-6ead46fede95\"}"
            }
        ],
        "last_entry": [
            "1772423092348-0",
            {
                "data": "{\"id\": \"msg:7749e72a-a2ed-4512-9d32-96db90b64da2\", \"from_agent\": \"orchestrator\", \"to_agent\": \"percy\", \"message_type\": \"task\", \"payload\": {\"task_type\": \"health_check\", \"note\": \"runbook smoke test\"}, \"timestamp\": \"2026-03-02T03:44:52.318059\", \"priority\": 2, \"ttl_seconds\": 86400, \"reply_to\": null, \"correlation_id\": \"3fc1ce3a-4228-49de-94a4-6ead46fede95\"}"
            }
        ]
    },
    "trace": {
        "trace_id": "1e594664-358d-46ef-96b8-c895176345fd",
        "span_id": "7deddd2b-7701-41d6-998d-0e467f26fe3b",
        "parent_span_id": null
    }
}
