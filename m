Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480746;
	b=pqr1huZ7R+g9mis6g4o+aV2Gn5vdhtRzSp9AmPibxb/K3cZx4VljgYgcvttY8bALTfOs
	 OPYcpgsvSpi3Gv0VBkelEZ2wFuFcDFpg/119wCtm5YdgmrE3xSf53uTfzfrgIVMVVe/yL
	 JNfruhtwDjYKfGrQZPLZuiD3kBkTeyi0CxHyVr/WCNFy7RCfDkt49QPbxYMaYJ98vCjcT
	 K9zzvLu3KdoERpNAJ2sM1wn8lkUtDaerXzvrsI7J/q0WFmPjk53YtaXRqCnBgN16GJGp9
	 /KbJJNbfswCmlM685jtokwyBBx+o4Ne1etY6doYt8wNzf7wbSX8MGfc4TUxaHw/3emw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480746;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=y3foywdCOLeJLZlOWpQpr8/xHrsPjDjHTd2XQjtmq8w=;
	b=QJQrd5CGV0qn53HVJ3fCGtp1sJ01pgWHicoEqv8VXZyYGtZc7qtb8wSIM+aoQfpvTav1
	 oo52OfrTNfQaUw+bjL7P4JyzEzFAtK8DNQ6YQHsTTkn12l/WZzDevHUpETZp/stc21UMZ
	 Bv1osiQpUNrfeKB7FEgyg3Y1MnMOqpJdWzMX+oUqMfLbyX8HdRdW5ln7DuZfwZF5xVF36
	 XMv0aMApii2M8MQKVr/42eXQBLrpRzGGtxDtqKbuPd+bF0mEZIcmIznmZl52IWa21GrpN
	 9E9uWlD0zq+HqkRQYEr5/yQyon7R+CQCJN5nrrAkCzlHy3C1WVsTSITo8KMmpw3tN+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="iprN8yW/";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="iprN8yW/";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33181606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33181606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iprN8yW/;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iprN8yW/
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2D17C219A7
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480744; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=y3foywdCOLeJLZlOWpQpr8/xHrsPjDjHTd2XQjtmq8w=;
	b=iprN8yW/RLmZYlAItr51OmenoqI4VwsDXuN8AQxMQtAVzXYKvkWEfNU58x5yWPcQ4VoVCn
	Xob3+N8BMXwQScHI2BWc66wsqsKVzInw95AOFGLeFcb0kPEYN2f/d5rOx+wyd2edZG7Rsa
	gcRPGVGMtQJo2YZeIDIeFRqD50JBwyY=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480744; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=y3foywdCOLeJLZlOWpQpr8/xHrsPjDjHTd2XQjtmq8w=;
	b=iprN8yW/RLmZYlAItr51OmenoqI4VwsDXuN8AQxMQtAVzXYKvkWEfNU58x5yWPcQ4VoVCn
	Xob3+N8BMXwQScHI2BWc66wsqsKVzInw95AOFGLeFcb0kPEYN2f/d5rOx+wyd2edZG7Rsa
	gcRPGVGMtQJo2YZeIDIeFRqD50JBwyY=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 05A101348F
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HNV3Lx9hI2szJQAAD6G6ig:T5
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:22 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 4/5] btrfs-progs: map-logical: fix the return value of write_extent_content()
Date: Thu, 17 Dec 2026 14:41:56 +1030
Message-ID: <831ee1d112e03d1e3272d79faefa643e641f4e85.1797480682.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797480682.git.wqu@suse.com>
References: <cover.1797480682.git.wqu@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

There are several bugs related to error code:

- write() error
  In that case we should use "-errno" as the error code, as @ret is
  ensured to be -1.

  Fix it by assigning "-errno" to @ret for "ret < 0" case.

- return value of write_extent_content() for successful run
  Which return @cur_len.

  Since short read are already addressed, there is no need to return
  @cur_len as the return value of write_extent_content().

  Fix it by always return 0 for a successful run.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 btrfs-map-logical.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/btrfs-map-logical.c b/btrfs-map-logical.c
index ba80c0db963a..944a8a916643 100644
--- a/btrfs-map-logical.c
+++ b/btrfs-map-logical.c
@@ -103,7 +103,10 @@ static int print_mapping_info(struct btrfs_fs_info *fs_info, u64 logical,
 	return ret;
 }
 
-/* Same requisition as print_mapping_info function */
+/*
+ * Return 0 if everything is fine.
+ * Return <0 for error.
+ */
 static int write_extent_content(struct btrfs_fs_info *fs_info, int out_fd,
 				u64 logical, u64 length, int mirror)
 {
@@ -125,7 +128,9 @@ static int write_extent_content(struct btrfs_fs_info *fs_info, int out_fd,
 		}
 		ret = write(out_fd, buffer, cur_len);
 		if (ret < 0 || ret != cur_len) {
-			if (ret > 0)
+			if (ret < 0)
+				ret = -errno;
+			else
 				ret = -EINTR;
 			errno = -ret;
 			error("output file write failed: %m");
@@ -133,7 +138,7 @@ static int write_extent_content(struct btrfs_fs_info *fs_info, int out_fd,
 		}
 		cur_offset += cur_len;
 	}
-	return ret;
+	return 0;
 }
 
 static const char * const map_logical_usage[] = {
-- 
2.56.1

