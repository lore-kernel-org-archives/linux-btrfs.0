Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227614;
	b=ald6c7n0PAmDQCEKkYJTzWCJnSsKTz/u7smHMwHgjQAfc0L1aRjBUHXtTOxeF5LE6/wI
	 lMviK+gvge603HVWpRhKks3mMGfEKvgS6xOnnSSZ7YQ4HTyncHqXr1B0xUpkdyeRxIQku
	 pKSnp+66tATSB1kw3Zjm2KVyac0VJMo6hB4Ga2veuSW2aCrVlgcOW3Y+lZn42zDl39WX5
	 6ucapvf6HC6EIZWpjEIc0ZL15Ltz9kGv6e1Kqmc0O+7s/Ai8NIpBsIr0SPgfXkkyWxQ/k
	 VlMzk3e1J67fcWVbDXuwrBvlEoNzKnmqrN4e6j3Z3EnhbIWGGD3Q/c1zD3PS9FNpC4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=peXpmCLIS3WcF0X/k+UhZNKCrRJRv3ZWX9en4+GcHbY=;
	b=pDLpXNU3UiKeMme/jOjf4t6KfMYWNz/Awh3sU49rFagoE/UxmcL1nErF6iJiYwmFnvTs
	 JjXgR63kGZ30+y36rX4AEtkYpxMat0IOfNwE4LIm5g/NalefQoA9jEYqRSESOOOKHbcsk
	 y8DXcYAR3w8wXMZEgVRw7CxIyDWa6vGaaxUV9O/RRUXlPk1K4A/947zuwm3c17ptw/2X+
	 OOk5zPM+CxyL8cWcteES1OYP6yVobZiC9knI6qfLHrP1o1IxKn8mWeQ2SdWFcaayUpH6u
	 CYfiI/70GHutt2GAkFO2USCNCfyyN4/YJWrb2NfwcLac9kcBLSuZksXRpMDxp0YhxIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTLGMrZm;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1465606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 05:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1465606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTLGMrZm
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so1633318a91.1
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 21:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797227613; x=1797832413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=peXpmCLIS3WcF0X/k+UhZNKCrRJRv3ZWX9en4+GcHbY=;
        b=QTLGMrZmS07MccymA8wclVlJlkn1DsRQK+KYX+/DAxrlutahmFX0cQo49dyhPdqKoP
         RU/7NUv0YXZCjySjLV56Ni9Ja6KfY2kL4J7Ar9PqNVKNnoafyTwOEcaP6i6qheIJY0+y
         E7CdXnY6VHv4SjXnelyp4FJ2QNElVrcnQPtRG+nrYf2s64gw91yZtUEkvPQKpNP99HYl
         X0lOO2R1RJ+D3IzTpk1ZUQeZGsIXKd9QJ+B70EwVLBUoEJ8kOzMpyEHYh44oqj1jLkXW
         wSSXdgaPxm/7vD4/4eE43PGEHUJ+LkIBlgu+KTba04gGYggq+YwdXxxbkZbUJZdhjLat
         31pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227613; x=1797832413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=peXpmCLIS3WcF0X/k+UhZNKCrRJRv3ZWX9en4+GcHbY=;
        b=tIWBiEqwCA5fE001XC+n2iGMMze7J1XjsBGDvDx85HrKEZNNLcznRLiaBOD44762zF
         cEDsFRGWA+d6Nni3pl6mhdR81++ajeZlVbcUCCLmJ6ehPL38A1jnA66Va77ZPyHe3dYc
         OMhY77/9Eh73V2x9ksLwm70DiCcK8zkkdxKnkcHy75UX0aFm70qbfULndSwLt+33KvVN
         19ClTTkFFkHSi+qTCIqHcl+HefRqrT3NbUeZH9HYQsKddh7mIDEDO0dVFuAAX6bGyzdc
         BH/wdGfpVVY3YNO38t57EDEZ6gsrxQcKSyPvR0Ns1vaEvvp5trb/Pt5ydqrWP2JAIkou
         x1mA==
X-Gm-Message-State: AB4q+uE7+nUipvlr+FQzMy2ZtCZRRlt25bcYlEdzmkZUidLDHA+gbUu5
	2+pKtdoUc2N+iLbITbhXs43HCermxve5Zre8jKglaejhyE1KfZRDa7cWQdy2SzSzSTMxDA==
X-Gm-Gg: AZFdTZc9F7oYqTodDqgFKigIzlIJ+MMvSO+zBBJcIx1eG1bxEm7iv4q3KZ7iq+EGkWw
	s48urMo3CgPm1uuU9ztr9XxLAkhYwXqQGC4X1apFzKICgHrtu0qV02IT+Da+E/twYztmc+KsC+6
	PBklCk+em4zJB+3yb208Wd/W9Jr9Oata0joFOzx3D4L5Clorg0xwbCvr442iAa+Xt1ralMu/i+g
	985MH+vTeKHQSMWvWOB03XrTw5qDpYkX8uFYUODbJHUcu6YCFFVBGy+Oth0ysEB9DfeFkHJeJVx
	npyfWzjth3q0H327AjT0wNNV9JWYbR5ytNo/ESkqHkNGjFvZjIFUej5eVwAi3AZL4VA1kPQECMg
	E04OGFgr6J4N2OsG5JJpaVKee3mZvTNH+ye0NjcO0EVrQgZ9wLF+jMRQ6TLCSqv+F/315Glap8E
	WmwLH4XsB/DS3ytHwR2dM2AI39j8nDrq/2TeG5mhPL1xGDpFtsIBsyZWlnEVPDgyHmTk8y6IDjU
	VjHOyoaxCWii4RRGXKm0uTvezlmzbdoI/+VHIbl7tqdGJvWBBaLv/xxrPaBOx3pr405dCc7D7NP
	KD5NxhM0wPwfpg1Y35RXo9Iivk+giwcKtDr/8XexMbkHRXfwZfrqfqFO03wqMt4EJJztqq0OE4I
	Z4FmDeg1tSAUS5ocfIHRkLvoGFVgUJxX5lIFcmg==
X-Received: by 2002:a17:90b:4987:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b8e9d2be69mr3857586a91.6.1797227612501;
        Sun, 13 Dec 2026 21:53:32 -0800 (PST)
Received: from r2fuzz.b903.lab ([75.127.12.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm15136162a91.1.2026.12.13.21.53.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:53:32 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 0/2] btrfs: fix two qgroup data reserved space leak when a transaction is aborted
Date: Mon, 14 Dec 2026 13:53:26 +0800
Message-Id: <20261214055326.63722-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797225828.git.wqu@suse.com>
References: <cover.1797225828.git.wqu@suse.com>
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

Hi Qu,

Thank you for the quick fix, and for also catching the second leak path
in btrfs_qgroup_account_extents()!

I applied both patches on top of mainline 7.4.0-rc6 (07aa4b02beee) with
KASAN, BTRFS_DEBUG/BTRFS_ASSERT, and FAILSLAB enabled, and verified the
series against:
- 20 iterations of our original fallocate() transaction-abort reproducer
- 10 iterations of multi-level qgroup (0/5 -> 1/1) fallocate()
  transaction-abort tests
- 36 commit-time failslab injections in syncfs() hitting
  btrfs_qgroup_account_extents() -> btrfs_find_all_roots() with multiple
  dirty extent records queued
- Normal qgroup hierarchy, fallocate/pwrite, commit, and unmount
  lifecycle checks

All runs completed cleanly (kernel Not tainted) with zero unreleased
qgroup reservation warnings, zero reservation underflows, and no KASAN
reports or kernel warnings in dmesg.

For the series:
Tested-by: Yifan Deng <cucdylandeng@gmail.com>

Best regards,
Yifan Deng
