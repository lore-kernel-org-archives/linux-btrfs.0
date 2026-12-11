Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012410;
	b=n9sBOVfR+Gd8fXfpC95WdteG8cjNzDIFLE+E69s5YKHZur3MXn7ZkjsfnbL+cGMY4xIn
	 cOftAAY87t0jOO9T81RpPoMyp0oqnMNHvxG6XxFxkACfuL0RUfPsEFh4d59aek97hqdck
	 ynNJNi/kRXx0l8Llq8sYKJ0SbaCrhxmr64oG1A0tneMrjpCHmnl3UA3ByD1d1gHcHzBRz
	 k6jtf5Z1Ho2PeoiosMnjE5jts1MDqSk+czpbllXeCPwZZ1tc68zEIIORRb2hE6MS4MF89
	 K/ZgrtQdGT5MQ36xBE0bwwe3BK0W8Ce+S5h/BnkgRShakM/Gu8do/orBCGesHV81F7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012410;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EsQU7Hl4LLlQERI/CnLfmJ/SQLRLXY1J4P3bRzb7iP0=;
	b=Q43DCC9SO3FeWCtVqcpQVhYL+IPkr/XdEWaxHLxIh/jdAmJk89prcEukuclEZz+ph1Ws
	 qfKpb/7OdAOrk3+LrEbTDS2/8EZJUlBT7uuijCm8pDVBV/AU6HH5Pq1eFoorDp2kMHzhO
	 wLUIE1EDlRCB+6WZWF4HxWJDGSbKmHpxEWFonW4EjtO053/BYb2jlPbN6N5Pa/0mG746K
	 mnm+jX7bJvcuDlAKBmNztmtsqxzFxx+cAuWMy+WCuK4R7d5ZDHFEeBxskwOu68WevBuFf
	 vqreVxIPGLcpdhgkRoqR1KQL70cvQJGRCFxRt9AwmASandokkLL0NNywt8u52gby9nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1viU1VX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EF6606A31A;
	Fri, 11 Dec 2026 18:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1viU1VX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797012410;
	b=f+TcuCkBO8vCuFUFZuc280I4n/DOZc2E3aN88cWPp+Sw1Oh8LlOamOmmd+79i2IcFb9H
	 JKExHT88dEDdgzYvB61o6EUBxgj9OqmEFuixYEqxzMGElqsrLUzIjcnCPXQsRrD+7q3pr
	 SuDL4co+5Qg+WXfRu+mwTJLhNkuxMlTNnCNcRZ9sn4gc8hVUZedDPCvPx/+cyEG2NHrln
	 Gm/v3Zum3uGQzMgzIdy+iAwLAbPFsQRrLjNbZRFT+blcFqo8XgFfkUioDGbimcdOTP35q
	 Px+hQmhA2+jT+VRQ5IZPTGoTjCrZAe9Tw4Pctd//5FUB32o0dwfJO6yz0s1cA0p1NMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797012410;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EsQU7Hl4LLlQERI/CnLfmJ/SQLRLXY1J4P3bRzb7iP0=;
	b=nIY3cjjSHt6u9w44DWoHzHOgmnCtxvVsPvru7rS+xASWxDU8gwbOGOODeCqi+gYwANTE
	 xFC2tURly1pwW3CnJ+mupOOsKiuY9X90WArFsLQCjCVYtefDfDzubMflTNg3htaLh22gD
	 Gz5kgghP6VAJSwUF0hIp1/2+kajo0fma0wgsQAh+XYC2YLUmbu4J9gQ4tcJmv8G7zw8rU
	 BqLS/6KbpNVKafsj6uE9C/fURwpDHrWuNaVbbY3pHETlVY06B5sXRAPGhonwQ0aBVYbbM
	 AeB19NpnR22u9Bvp5uatHckTZNtHZsEVyP5t+hZT8mZEvdbvQeIXATo0bIr23iXaMhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 09F821F01562;
	Fri, 11 Dec 2026 18:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012410;
	bh=EsQU7Hl4LLlQERI/CnLfmJ/SQLRLXY1J4P3bRzb7iP0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=K1viU1VX+uXGQUc0fIG7UyJy7dF8q+xpnaASkk3INLM8kw0/LWNAtBMFr2/yqI+JR
	 olHn3YXD74d5OLkqNwnmgmE6q1W8xl9a/lFSowxAGvV2gcEKtCHhbGtjP0MN4Wxz6d
	 jOoDlYjPaZOkLsYu3fHLwtlRXUWdjMifvsuAKqDu69kEBTVklQATFUs9LUKEdo9P3l
	 vVdJxNSZhktNDSRNaOSJnrYWdzD/Mr5LiHv5BbgBZ1ompwNalJcC30TU6LotsNV6q5
	 B6I5ngHlJfElJOHWCccI5kBB0zkVSGvMQGQrgxRQnR6HHX72hmL0xuZsgbiqHPkXTN
	 sge6eqp3tyMyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8AFC85296A;
	Fri, 11 Dec 2026 18:06:49 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 18:03:57 +0000
Subject: [PATCH 6.18.y] btrfs: don't stash io_uring encoded data across
 -EAGAIN
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-btrfs-uring-618-v1-1-404ea099ed78@certik.com>
X-B4-Tracking: v=1; b=H4sIAAw7HGsC/12NzQrCMBCEX6Xs2a0mlhB8FekhP9s2IolkU1FK3
 91Ebx7nY+abDZhyIIZLt0GmZ+CQYg3i0IFbTJwJg68Z5EkqIYVAW/LEuOYQZ1RC43lSg5aDdd5
 ZqKtHpim8vsYrqF7o/g3jj/Nqb+RK07WmNUxos4luaYgp+pLSHRs//t3Avn8AwirI6KsAAAA=
X-Change-ID: 20261211-btrfs-uring-618-3f64824bcdcb
To: stable@vger.kernel.org
Cc: Yang Xiuwei <yangxiuwei@kylinos.cn>, David Sterba <dsterba@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797012236; l=3264;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=qljiquI2WJ1F7IVe9gK773Xq7EmJPQ4vU0OLQfnOy0Q=;
 b=phzPcIPNSA4VcwzrAhOyX70ntBDW8YhuFwu9w9LElEHx5Z85BpHlK7DwsJeeOBwFhdmpbjZpj
 tOU8JND5dyrC6QCPQOyX5rpRgx50yaV4QhWDEfZxXAK3U4bG2evwp/j
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Yang Xiuwei <yangxiuwei@kylinos.cn>

commit 51562a8cb11628d3a5e105b4c347ec5473e5745f upstream.

Returning -EAGAIN while leaving btrfs_uring_encoded_data in the cmd PDU
leaks if the request is cancelled or the ring exits before reissue.
io_uring does not free driver PDU allocations on cleanup.

Write: io_queue_sqe() always issues with IO_URING_F_NONBLOCK first, so
return -EAGAIN before allocating and free data on every exit.

Read: free on nowait -EAGAIN too; only -EIOCBQUEUED keeps the allocation
for btrfs_uring_read_finished().

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Fixes: e32dcdb0af9f ("btrfs: add io_uring interface for encoded writes")
Signed-off-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry pick.

Tested on v6.18.67: x86_64 allmodconfig W=1 build of fs/btrfs/ioctl.o,
base vs patched, no new warnings. Both kernels boot under QEMU/KVM and
pass the built-in btrfs sanity tests. The io_uring encoded read/write
-EAGAIN reissue path was checked in the source, not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 fs/btrfs/ioctl.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 46dbac91b557..888d22b7ad36 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4910,7 +4910,7 @@ static int btrfs_uring_encoded_read(struct io_uring_cmd *cmd, unsigned int issue
 	ret = btrfs_encoded_read(&kiocb, &data->iter, &data->args, &cached_state,
 				 &disk_bytenr, &disk_io_size);
 	if (ret == -EAGAIN)
-		goto out_acct;
+		goto out_free;
 	if (ret < 0 && ret != -EIOCBQUEUED)
 		goto out_free;
 
@@ -4952,8 +4952,10 @@ static int btrfs_uring_encoded_read(struct io_uring_cmd *cmd, unsigned int issue
 		add_rchar(current, ret);
 	inc_syscr(current);
 
-	if (ret != -EIOCBQUEUED && ret != -EAGAIN)
+	if (ret != -EIOCBQUEUED) {
 		kfree(data);
+		bc->data = NULL;
+	}
 
 	return ret;
 }
@@ -4988,6 +4990,11 @@ static int btrfs_uring_encoded_write(struct io_uring_cmd *cmd, unsigned int issu
 		goto out_acct;
 	}
 
+	if (issue_flags & IO_URING_F_NONBLOCK) {
+		ret = -EAGAIN;
+		goto out_acct;
+	}
+
 	if (!data) {
 		data = kzalloc(sizeof(*data), GFP_NOFS);
 		if (!data) {
@@ -5056,11 +5063,6 @@ static int btrfs_uring_encoded_write(struct io_uring_cmd *cmd, unsigned int issu
 		}
 	}
 
-	if (issue_flags & IO_URING_F_NONBLOCK) {
-		ret = -EAGAIN;
-		goto out_acct;
-	}
-
 	pos = data->args.offset;
 	ret = rw_verify_area(WRITE, file, &pos, data->args.len);
 	if (ret < 0)
@@ -5086,8 +5088,8 @@ static int btrfs_uring_encoded_write(struct io_uring_cmd *cmd, unsigned int issu
 		add_wchar(current, ret);
 	inc_syscw(current);
 
-	if (ret != -EAGAIN)
-		kfree(data);
+	kfree(data);
+	bc->data = NULL;
 	return ret;
 }
 

---
base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
change-id: 20261211-btrfs-uring-618-3f64824bcdcb

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


