/**
 * @file test_websocket_client.h
 * @brief Test WebSocket client for unit testing
 *
 * Simple WebSocket client implementation for testing WebSocketServer.
 * Uses libwebsockets client API.
 */

#ifndef TEST_WEBSOCKET_CLIENT_H
#define TEST_WEBSOCKET_CLIENT_H

#include <chrono>
#include <condition_variable>
#include <libwebsockets.h>
#include <mutex>
#include <queue>
#include <string>

class TestWebSocketClient {
  public:
    TestWebSocketClient() : wsi_(nullptr), context_(nullptr), connected_(false) {}

    ~TestWebSocketClient() {
        disconnect();
    }

    /**
     * Connect to WebSocket server
     * @param url WebSocket URL (e.g., "ws://localhost:7400")
     * @return true if connection successful
     */
    bool connect(const std::string& url);

    /**
     * Disconnect from server
     */
    void disconnect();

    /**
     * Send message to server
     * @param message Message to send
     * @return true if send successful
     */
    bool send(const std::string& message);

    /**
     * Wait for incoming message
     * @param timeout Maximum wait time
     * @return Received message (empty if timeout)
     */
    std::string wait_for_message(std::chrono::milliseconds timeout);

    /**
     * Set authentication header
     * @param auth Authorization header value (e.g., "Bearer token")
     */
    void set_auth_header(const std::string& auth) {
        auth_header_ = auth;
    }

    /**
     * Set Origin header (not sent by default, matching the MCP bridge)
     * @param origin Origin header value (e.g., "https://example.com")
     */
    void set_origin(const std::string& origin) {
        origin_ = origin;
    }

    /**
     * Set address to connect to (default: "localhost")
     */
    void set_address(const std::string& address) {
        address_ = address;
    }

    /**
     * Omit the Sec-WebSocket-Protocol header
     */
    void omit_subprotocol() {
        send_subprotocol_ = false;
    }

    /**
     * Check if connected
     */
    bool is_connected() const {
        return connected_;
    }

  private:
    struct lws* wsi_;
    struct lws_context* context_;
    bool connected_;
    std::string auth_header_;
    std::string origin_;
    std::string address_ = "localhost";
    bool send_subprotocol_ = true;

    // Message queue
    std::queue<std::string> message_queue_;
    std::mutex queue_mutex_;
    std::condition_variable queue_cv_;

    // libwebsockets callback
    static int callback(struct lws* wsi, enum lws_callback_reasons reason, void* user, void* in,
                        size_t len);

    // Internal message handler
    void on_message_received(const std::string& message);
};

#endif  // TEST_WEBSOCKET_CLIENT_H
