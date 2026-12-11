Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969698;
	b=f5cMx5MMYl/XLCYU0RyiqQQT806w3uD4HQOTT9By7YhAo7NKdm8tP2zSNvhB873s03pQ
	 3HA8ePoAqn/fnbUl9EZBEeAoLkezxlomODKJ27Ki/yJj529ZCuWSel5LBgZoltLJRllDf
	 lYknZfMyiZNmKXsaCDtS1j01UUPmvV5u+NEWZyvJuL+2LPqHcUXHgBny4EbjOn1rgu0AF
	 o6SZSBxYFSU63hsVIICi53mbvHRHzzw5HqxKkk1T1I4pJsr99r6vrTxhAzvnHsvB33zyp
	 z5aBm+YPs5xaoEfuS/QsSE4A+3/FN0ZvaF0AWIiQOWW+vxAGo8z4GhXwDkq1PW++3Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969698;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fDKW2vA8RXWxyanQproYuWnmCEvFG479vUxqdHXVi7w=;
	b=RWgXZK9i59OG94NejQgVeRYagau+IsQPJvhdSmgL0RlKIBEeyCab4aEcKQH4F0+WPQBy
	 nQjZncGH26+va3WhJUeD7Aevbfc2oAMG7N2AYNyDxA1vC7O9p+zu0bg/WFWkGYtc1ikOD
	 R7KKChnAEPWTMlq6EOtkdafMm45SrRngM8SWt2xMeDXIf3Tijo0pnf5YUMofBP05FwQQy
	 c/VeBnRuv5dSw7rsnZuHOOw5Z6R6aTDI+sDZ0CQmg395AESMyRyrgiwpGFBtY+66Dktw5
	 ocECU+BFdBQ0d0taVFFLeX6MYwuRd5G1zqNksr4NPlXVkvJv6nmZAPPYuadh//e4oeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ua8PVnhU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD5D606A680;
	Fri, 11 Dec 2026 06:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ua8PVnhU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969697;
	b=slDLeWjZxAVMlmYS2Pn2EdS9hvP5x0iV+evaAFpIc6lfDcrYqZOvSLxREg/+qLfi/zwl
	 aubmKsmfCX6XzJeumvbrKcM9Izno1H73hDQbZPQngXLeyme+W21U2diSFNyVTrurfZfSU
	 rsbUHUfVwMF9nvIhssjxN2eOe1XPbGflLOcoD0DtsNIWJNqKTlmtOEqF/EDGSR0nEA/0u
	 ifBGjXD9dao6Xkh8HDN7UNrnSJgekZXJwHG7q8X+MmaCqoTyvT4vHMRSrZzfXtS/2bD3h
	 mA+TGG9Oqnl6uhbgSaxb+DYjs6vGhQz6q8oFumWdHDHjyA3eZwQONK+XKAcrKiYi6uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969697;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fDKW2vA8RXWxyanQproYuWnmCEvFG479vUxqdHXVi7w=;
	b=byjXMtlqJGHM2EFuJvALcVvXhzwy4iVmRHzDMKsgBBd41Hx1Rs+oDarrAaY35hZozXy/
	 I8Oh8JiHHwcUyzFPSYhd5qzksVHFjxllqUTVT2qtklQ6+PqFzW6ZO+7wXyBefrdNdD2t2
	 ozdkjaCRwDwf1CcoSyqzAskw88hYW+nhKKag+AjFmjdTKKUKFYYqgUyWv22BaDvBqK+ZO
	 VSwNav6J0ulXmYndPI3DPV8uIsQSiKezcIFsHIIK/OCggX7adAP6V6B1TVsy9ChfRT2XS
	 Wc8SAXqkWLuYEftyquMvhim9j8f+lYv93b+EB4iFA/BTCNRD6A+CZSJFM0o0JJNSo0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 57C551F00A10;
	Fri, 11 Dec 2026 06:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969697;
	bh=fDKW2vA8RXWxyanQproYuWnmCEvFG479vUxqdHXVi7w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ua8PVnhUOZ9+nXRnVNWluh1m+vT5OiUuK39mgPNaZbaIxz5dpHWWJSNiL3GX41LNF
	 KVEOgbC7hM3MH7z1gMIEFxftVvXcT8kmHRPdKtGZKva2Jyk07CBacCWS4w8XibroZI
	 yb/8obesajW2qflrQ2nArmteOGWwiPh0Tkupf6fxSBelVdeyLiuTa6VXJerobGxWK4
	 Q32Z4fIsAB8Xo+vaoV97DYEzWrux5LHoUiJqI/IxsIIINmJRNz8GXU0UseSHB5hKRu
	 x28AaAMl4kJlXrmBom6nfGGIrIsLw19OYHHcUWI3AFLj+0ZWwHX2KqLQJGB2p+p4U2
	 HAzCqzkBG8dYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D8BE452553;
	Fri, 11 Dec 2026 06:14:56 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 06:07:31 +0000
Subject: [PATCH 6.1.y 2/2] tipc: Dont send random pad bytes in
 RESET/ACTIVATE messages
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
Message-Id: <20261211-btrfs-tipc-61b-v1-2-e04d65f24c25@certik.com>
References: <20261211-btrfs-tipc-61b-v1-0-e04d65f24c25@certik.com>
In-Reply-To: <20261211-btrfs-tipc-61b-v1-0-e04d65f24c25@certik.com>
To: stable@vger.kernel.org
Cc: FAN YE <fy15309206903@gmail.com>, David Sterba <dsterba@suse.com>, 
 Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, Jon Maloy <jmaloy@redhat.com>, 
 netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796969249; l=2802;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=q/O8B7P02Evc6wAlEcBaw1twyidjP33poGddxRxsDzw=;
 b=4DS6TKJQmL3W25zF80T0NAEjqH0Zgsd6cYFsuEDKArSOGag1TAyRlmHSZYeUtcNaV1m94lmUt
 FLDEyOcS0KmAlyGuOfzoXCrBebsQixHA2IfXgjN4q81tZq3MeJ2TI4x
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: David Laight <david.laight.linux@gmail.com>

commit 81c600c26302a27852ed8b19c5f2f647ea3555c9 upstream.

The interface name is passed in a fixed length (TIPC_MAX_IF_NAME) buffer.
Replace the strcpy(data, l->if_name) with memcpy() so that the
pad bytes are actually written (l->if_name[] is zero padded)
rather than sending random bytes from the skb to the remote system.

Replace two other strcpy() with strscpy().

Fixes: e74a386d70c7 ("tipc: remove pre-allocated message header in link struct")
Signed-off-by: David Laight <david.laight.linux@gmail.com>
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20260829115813.188600-1-david.laight.linux@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.1.y: strscpy() requires an explicit size ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y has only the three-argument strscpy(), so the two converted
calls pass sizeof() of the destination. The memcpy() change that
stops the random pad bytes is the upstream one.

Tested on v6.1.194:
- x86_64 allmodconfig W=1 build of net/tipc/link.o, base vs patched,
  no new warnings
- booted base and patched kernels under QEMU/KVM with TIPC set up in
  single-node mode. A two-node exchange was not run, so the frame
  contents were checked in the source only.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 net/tipc/link.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/tipc/link.c b/net/tipc/link.c
index 6c6d8546c578..9bdb054eafaa 100644
--- a/net/tipc/link.c
+++ b/net/tipc/link.c
@@ -528,7 +528,7 @@ bool tipc_link_create(struct net *net, char *if_name, int bearer_id,
 	snprintf(l->name, sizeof(l->name), "%s:%s-%s:unknown",
 		 self_str, if_name, peer_str);
 
-	strcpy(l->if_name, if_name);
+	strscpy(l->if_name, if_name, sizeof(l->if_name));
 	l->addr = peer;
 	l->peer_caps = peer_caps;
 	l->net = net;
@@ -599,7 +599,7 @@ bool tipc_link_bc_create(struct net *net, u32 ownnode, u32 peer, u8 *peer_id,
 		snprintf(l->name, sizeof(l->name), "%s:%s", tipc_bclink_name,
 			 peer_str);
 	} else {
-		strcpy(l->name, tipc_bclink_name);
+		strscpy(l->name, tipc_bclink_name, sizeof(l->name));
 	}
 	trace_tipc_link_reset(l, TIPC_DUMP_ALL, "bclink created!");
 	tipc_link_reset(l);
@@ -1923,7 +1923,7 @@ static void tipc_link_build_proto_msg(struct tipc_link *l, int mtyp, bool probe,
 			msg_set_dest_session(hdr, l->peer_session);
 		}
 		msg_set_max_pkt(hdr, l->advertised_mtu);
-		strcpy(data, l->if_name);
+		memcpy(data, l->if_name, TIPC_MAX_IF_NAME);
 		msg_set_size(hdr, INT_H_SIZE + TIPC_MAX_IF_NAME);
 		skb_trim(skb, INT_H_SIZE + TIPC_MAX_IF_NAME);
 	}

-- 
2.43.0


