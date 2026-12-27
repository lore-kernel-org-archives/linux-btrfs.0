Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360611;
	b=B5+EMSvEuZEx/75gmN4q6CZ8sry9Xprw2pqpsCFmE1YY3HYYAX5hHVxMtg+tWwZOl2O6
	 G/3wQ8+UjWeVtwqYuMAjc/peuOOHBwooa7DhPb3Ir1OekJwJAn2o8lzVOcJdUoY0cg0rn
	 ElBGNbNqR5eTxoXio627dbi1sZ5dgHhqm06YiImMAxGuZSxp4Z6MoZjPk/wCXLfkFVnnO
	 d0tzdlfePKCt1WqTYybMANGsmkVubPTVXC57Etqzap/9q9MBNHS3wZLqPLRl0GdVHHr1K
	 OZT/IGoMoxhGiMElwjbBBPhc3INdBj9Sg6ATYQroLmJqsLcYojnur7ca2U7N5sdYtMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oWK9uz8nCiSDJ8YtbUTtDNbq228eExNjA9h9raZv8lM=;
	b=2mvNpsQeUv2SGqV3qMURyNvUq5w1mzHkxiCLNtGCk4BbcApFF2e9ZLbrSWlpI0f0e2yy
	 W0QglHXz0/GJBhbO0dUGkzLEm+dnfi0A5XX3UAZ+OSotT/+0LmLiwwIVXLNNljRgdQRqd
	 myMAgh1BMUoJ6/Ar3sHgVv4BNYs0ssVhtAFjFA1RhVWqn6lb5BKTjRrxXaFidbNZX3BvM
	 8dYfZK6PDS1nnuYiqWcvp0e4W0sWn6pmH0S7obvHKCc4gojRkdt0HC0ZyifKNZ4xMb+j8
	 Ff5i7pw6GHmkWO88urVcKuceQj/ApIAJtJAq1qJffoA0F1B9XhtB/vqu7kXH30JhrAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYGAG8eN;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582E2606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYGAG8eN
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efdb556955so2340091f8f.3
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 00:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798360610; x=1798965410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWK9uz8nCiSDJ8YtbUTtDNbq228eExNjA9h9raZv8lM=;
        b=cYGAG8eNKC1UnrHNXdx9D9OdfQIhl24YX5LWKSG1unxDPKByCVXmtl/wvwTE1E9YI2
         DlfCOgDSF9e4Zi03YRfgiXDLTLLqzHn7cvH5la8U2YtXtuIm56EHn1/g1leyDJZhupba
         ZJdAeAN1imoAAeDNCSPXaxvsL7yv9HYviO7HJLZx2J6f5ahzLbyE9VzWVm3n57tqBws4
         k9M/7u/xa+J6mES00/0KCxdjjnffFCPpfLLI/iHX6DMA9gQfuBDZ5v0sN1h4cbCLep14
         lez+V5ciOr+Vt0nkDFQjhIL/zQ5fkZZ+vfo2FpsClBV+DSs/H55aus540xq5IkmTt/L/
         2F4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360610; x=1798965410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWK9uz8nCiSDJ8YtbUTtDNbq228eExNjA9h9raZv8lM=;
        b=zGl9/NyuxIv6AjUZv/xFir33TX/LQxFge8HtuKvwp9znvQqbeoU0jiPtlWo5zO/Uz9
         fsXiZc7AisB/QLQEqvvzaNuXPa4gDYRWmVZDf63Uu8KdLIuAhakmsNnOSFLSkLrq/QTu
         wWMf64V1DHYxU77EHND4fwU0YAKOahrhhzgmWlBOlO/ci8agy5hg9rhQMgT6U686LqOD
         BAjVEBgzJ3yzDeACSvF6oA/uUy++rRept/eOf2nKqm70XUB1tU+IwI0rvYoRixDNIlYh
         /s2t2TFKJmGKzAwTeoTJNoRUoDHFSONLgLjMXDx5fugGDHEwbxNGLRfntb/tSqpa/zwV
         flQw==
X-Gm-Message-State: AB4q+uG61xUiqNCs8tXXGoX/itTEjaB9AcX553W3HIG7bXSOg1OEgYzV
	FdKKfxiwcghUlOIYuIIhENOrwb3jPMdSPM4ZU4oxXaY+CuxLgwJ3DBks
X-Gm-Gg: AZFdTZdGO2RysjtAg7Cov24WOwnpKxVPy0lxKhxPpB1WZgJKEUMFB37sQRvm6MmGwnw
	psbOQDULnqHclCBAriEzTlWVIVOIWQhoT3+dbZvUHPsiCTkxai1Xg3Wq8Nu36ukkI1fbnGe6PRv
	tBrbuJYionVQSQHZ3jz+x09gnrCtg4ojjzKD+s4SJqRmtbZZGTPPoAHcgbvf0ksm3t7tXNb8oc9
	g/bKCEOKFlBxF2hLszxf4WC56xMO5nUQ2zkaNuhTcGbyjJSg8TwZIR4fpafzD2jIDgSkv8v/nS4
	o5PKnrmQZozx9X2yZAkZPnzvGgTEOj03cvIP147DCh1riulpzWmDrBVU5c/wXnRAppRA83q8PU0
	wvqaYcC95Q1/Znt2p6GN1AblzfnaqVen4cYkOzUQusuyDIT6VMUzzXXWcP2JnSTYEc/Lj+2RTag
	8JrmEc5biSjPEAYPTZHG+TGakgV3HPrEUJ0S9dhPc/jJBCfGkKFU16dVdJxuHhTYQelzOcu6hZ3
	88AymzO8E8h1IP3jTm9V6Q/qOMX/PlWxVsdR3ZO8ZkASsLY3w9GUGt3d8160+kf4q78UQbEyyAK
	rfn5okvCLzPMn9SdePkUcMs+T/ak00DpWguFhZTsO12tPK3EbUugyauRmPBsN7A9I9MUlo1a/E5
	8rPyH9dJTBC7xqaOaYwPH6GnlkHx6ArCb26DVTv7D/TKgogMUXdCgjFASulfmDlU=
X-Received: by 2002:a05:6000:178a:b0:4f1:3630:f725 with SMTP id ffacd0b85a97d-4f13630f810mr27778244f8f.47.1798360609514;
        Sun, 27 Dec 2026 00:36:49 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm49073612f8f.21.2026.12.27.00.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:36:49 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>
Subject: Re: [PATCH] btrfs: update available space after replacing a missing device
Date: Sun, 27 Dec 2026 09:36:47 +0100
Message-ID: <20261227083647.317088-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <1ba1e8a9-5d1e-4786-a5ee-422723c16bc1@gmx.com>
References: <20261227074114.245323-1-caberliner@gmail.com> <1ba1e8a9-5d1e-4786-a5ee-422723c16bc1@gmx.com>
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

On Sun, 27 Dec 2026 18:42:39 +1030, Qu Wenruo wrote:
> I'm wondering can we only do this after replacing a missing device.
>
> For regular device replacement, it should not cause any new RW spaces.

From looking at the code, yes. A regular replace does not add any new
RW space.

I would check for !BTRFS_DEV_STATE_WRITEABLE on the source device instead
of a missing device, as replacing a seed device also adds new RW space.

I will try that for v2.

Thanks,
Christoph
