Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159079;
	b=h8ZIHt6IWpjEF3teTzKgysglUlIgHKeyidJ5kXU9aBpG/Sthn6UHYfI7BgQcfoQRF9s7
	 JN0JQjNvTXT8hOc8Gapu3Zjrm42Eih2HlCQca0E0WsaYQI8LlZtpPnPDTiUvqi36kRwHu
	 YqCHxt2qL4SGuhbChbEt+CQDYZtZckkE6unfgybYwxgQnIHbaaZ6TE8wxAgWR0Qx7C9Sp
	 2jjjf9YRg7P4VjnIsIrGjoXyL66n78bCS4kXqrE9bKazBXWbO2M7uuIB00RFOwap7jIZv
	 RpL4lnOHLvbpCm1SG777/Q5nvMbhRmsuHwkPDiLSFf8koXWiqCTR6FX+QruUI3/d95w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159079;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=R26Qduo8g8THz2VsJtuQWOJ06Ri2LPrwhqPAKwYSmmU=;
	b=KD886PnqGwEvfhFkBAYYh2IlrAneu1JcGC9+QdtI8hnE6rN8a40zwk1Td8YhtKklzLxy
	 wW+UJSso7JkNwxc1ZaXBQL3sGjFL13bAsaxVhUUNJXy9F4luT6a8Lpx0k5Ln+XwS89H9x
	 BwZRKurZMSfvObZZfKP+Uwvkx4Mz5QXDpdwVOz9JIFa7GcFwAv8W9merIxxJC+FMdO6lK
	 KzsKEqd7AhARIjbHMobIJq1GrIgrBoxlNw2QQodUaWFPNSqobgTCJB5djI6EAlrS7rTLI
	 5EP6YxyWDA4Sr/24B7UJTTsFn6xUtofQO7ui1DgjdmH3NatzRL7W9HcI/o1UHvTYbXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=jlQqnJMF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=si8PsBkf;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D518D606A31A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 21:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D518D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=jlQqnJMF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=si8PsBkf
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 455FE7A035D
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 16:04:38 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 16:04:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796159078; x=
	1796245478; bh=R26Qduo8g8THz2VsJtuQWOJ06Ri2LPrwhqPAKwYSmmU=; b=j
	lQqnJMFM9Hq6Ve3REoFJ2xURl7G2jRYQuo3o6xu46Q+vl9FO+udBlpOoKpcpjHdR
	xqDDm2o3ZlEkqZvPYX2r0672EI6fLGzxyUnkakI2P2epXa+mjWMS/salFTyFhnT+
	CwmNSwG9Xq3QaYs2HhYY99t8x66QrxplqEEJ+YrtHcORAwfSFIOj9EU0841Leeb5
	RDfEha+FEUU73Uka45lI+OGT7d8FzaoXbN4VkDCjmOoI3EsbpmvyCzqYkpeLMov5
	Ci2fPipJn6/NpGEmR8Ir4yVYqghJru4qx9Uu+TVl0Z7XplmTcXSZMNKYnMsNUg+K
	r1V41e4UPDhThL3+7J4DA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796159078; x=1796245478; bh=R26Qduo8g8THz2VsJtuQWOJ06Ri2
	LPrwhqPAKwYSmmU=; b=si8PsBkf9iidUkyuvtozdefF7guw68C4tqpD9bqBKCZ6
	quSeDBYYy60wJuC3lDxlTCVcBEV3WZhBv1qWwSHVZzYTjSZiyWs++jJUUkj5Z0UX
	/m/NcHfw2wsMivXM7h8zNlQXQf1hYvVL2F0M9ZYr7gTqnlQJC5bipz9EG7wTNcz4
	rXljzYGqldN/bp5rXQ3+97PaDB+wroSjmkLAHO6r51J5BzIVbvZPcH1nFeCdvACs
	QEduIrIjNo3KX4XHj/S7pJpbPn5bB7xnUliyVEZ6RDjcmJ/NLlHSbLPiie4tWaR7
	3m/pyfF5dfBTkWj2nkMWKEmME/co2zmq4oHSHX78tw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796159078; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:B9XLC2uu4QGbpH+o5lJA57ky96XQ6g8zX1pma3csHt1CwyF
	m4uAt0jgXXP/ZMMortmfZDMBSojYG1rwIB5mZw9nKN6+NqhkzKfLEQysZ+LxsBJD
	CTZmyNK1jf1jAhfVi63ZsBEL8WMCxBg5JAkhn8itfxnqV0pkWMaKHCbVGhMcjD2Z
	pK00av3gxg826Ti3yGgR/ndyWwMGECiBtV4gCwc7ZYA1nFRlnfagIdyft5m50vD0
	dsYYxe0rxJFUzxhRIG5XMeGkSINeBHBgKaNMVdW6svlHPmYRngctgNUwowkK8Fpf
	GmuIWT2tpMZZkSTb1tB01UEiTBT9dkB5gGcaVdg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:sXLp6ckY2iGxur02o2J20JFxa6H6dbZPdpd7LLUJz6I=:z0MgGxgD3IaEyPRRFVVn4w5Onxhadn8QSaGvVe4MUoE=;
X-ME-Sender: <xms:ZjYPa10zhz2at_nit2a5WWwNrVM0-gJChGBc08yvvZDOKLxLrEmdyw>
    <xme:ZjYPayEMBoN16B9LPUGQa9PDsbmVN7RdJUJoJdN3gJOTZMKEUk9ZG8SjYLy7PIPan
    NZQw0xE0VOr7dTrYX88Xh2L29LC9Xjcwy3y5RDPKYLGq5b2g4pBMkA>
X-ME-Received: <xmr:ZjYPazjGLTkbt59DUAGQFi50SHwR0OS63dw2nfJYb57KaoK_xSRJCCHI>
X-ME-Proxy-Cause: dmFkZTEn9P75WuXSkmNbQlmdYicwz9clw0F6kUt5L72eTusUZQMKirC8gO55qE7xkRPaFx
    PN/YYoz9a2D8y7IcoZwGO0PZHbefLNcrqmjv5WR0rM+hQzmorKZWM9YAhIqu7gthYkeimV
    hOsepzbXsKPJyg5tPB+G7vJIACNz7tTqkgCR+oF/4lhAq+I6t7UoIU9a7xlnYTLz5/Bm2W
    wYTHx+yn+3CbOwmU4wXgmtftYMABZ3jsAQT4/juRwGUuQkfRqVuatY90OtTjlszn1Slhyg
    JRFK/s3t5N//L/xzamVITDicPvbIJpFV2P3l9QDVzoMAY93vgEaeyn3bJQnkjA253NJWAs
    kIfpYvxlYcKfRoe/hgXWG9vwaGEEQuV25EEAsa/EHy2wzNneaTtnHhrZBM+tQTP0/rfh4J
    97yI7Nat5Ji5HIe3EVMqHKlHBHyZtKdvJcY56764t6tjDlm76VrEEiKtzZp1MzJ7IERZ6l
    ipgMcQevkxAlK8gYdVnYUiVW4e7M7TaJubqk/iXjeJAj5xFD2eSf1NcbB+67vQwuXerfAF
    358Iact21/B0hvlyw4PnmJcm5nAz52H8s3pL5XWOSnMga5inXvY3OiHJ47+f2sxvPyKP6Y
    oEoi79G8o89ev5V39/udl6zRRauWyTdoBAvsjQDmd0z2lFKFc3bDb1J9zwNw
X-ME-Proxy: <xmx:ZjYPa9_-Dey8n4VFzN3-mjPf2XElYBEQ7Sph_rPzd38cvj1VrZB5Gg>
    <xmx:ZjYPa6pcTFaRbbSPrkkNfEN57tFvycGXcWcijPW43VFIw6r6kGL9Qw>
    <xmx:ZjYPa88bFNAhcta9tBcZ3RlcWv_lzeb6pyVJE6O3Ml5T9Mbc6ReAlQ>
    <xmx:ZjYPa-WD9Kns8czbcidJqNhlj58D-x1Ay19ok2X0_L8G3ILb-Ufm6g>
    <xmx:ZjYPaz2cFrDkABDS0Xd_DI3ZRNycw-AOk8V4Jh5_8qbapcW7TprHSoW3>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 16:04:37 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH 2/2] btrfs: arm periodic reclaim when it is enabled
Date: Tue,  1 Dec 2026 13:03:59 -0800
Message-ID: <cd9a9919bf398d1706f70a4d9d1ecf2465d7585c.1796158939.git.boris@bur.io>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796158939.git.boris@bur.io>
References: <cover.1796158939.git.boris@bur.io>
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

periodic_reclaim_ready starts out clear and is only set by freeing
space or making forward progress on relocation. The point of it is to
avoid senselessly re-running relocation sweeps. Allowing one sweep after
enablement to get past potentially horrible fragmentation (that might
have gotten the user to want to enable reclaim) seems like a reasonable
tradeoff.

Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/sysfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
index 89b0a4ef4063..51ad79220057 100644
--- a/fs/btrfs/sysfs.c
+++ b/fs/btrfs/sysfs.c
@@ -893,7 +893,10 @@ static ssize_t btrfs_sinfo_periodic_reclaim_store(struct kobject *kobj,
 	if (periodic_reclaim < 0)
 		return -EINVAL;
 
+	spin_lock(&space_info->lock);
 	WRITE_ONCE(space_info->periodic_reclaim, periodic_reclaim != 0);
+	btrfs_set_periodic_reclaim_ready(space_info, true);
+	spin_unlock(&space_info->lock);
 
 	return len;
 }
-- 
2.56.0

