Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798491950;
	b=EVIRu8GYtH9KbR8qtXqq8rXXRCiLlzI0fXm+PBSVPuYx03jjXWX/9ekE0uYH0TDycCQT
	 5Fxx7ATrLq1AYv4Rai1EL6/BBN9VOqnDH19I3VbSZygmi2dcZftLpwotfRqr2WtGeqlBM
	 jyT1iitI+tbC9t3wWDo41rN5ZmriSaarnZm/Xtytnwy+CDsK0k+6d0blaKU46vJ+vxw6S
	 kcia9xyJORDFLGeF2YpUj3K/7tpiUfq68orulB7nGoZv/RnPRt9dGpZiOAURdvrU9keQQ
	 uQNZ3Hi+UtgOi7VYgTacT83BHLo+srKjHPGhiiRGsh57mjnSW7XHQ3qniikioZ9aywg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=loJfYCsHJPrsOI/eDFFIE7Elh8u4hGcCJST/63Xz32Q=;
	b=FKnSN+JXTsu/wPDDEBTqwlQGpOLIaeKuucjED4DgOJETH1Y2lLhGetZbYTpHIXE8ygIq
	 HJEgZnufoXxR4Q69tJcWMTQQaRFcH8+jtg9lFgUGO3URXYBqTRWhG5M7D03n9LEt1T2ps
	 jyOqal4UKIuZTJHcSDSToH/G/hlZWgf1LowZEkycJT0or0ub12WQuP5XNotAJbdibykNe
	 feFHxJrKRoslYH3Ln3yG8FGsNoDG/tAMsElkcZasyXSKpKVUixnLE9JHtzEngM4zhtX5m
	 Fe7nYeUrAxlekXd2k1VOW1cLybnQQTmzAX9Xq6wgYFm89EUzc5pYoRrJU+L6Ptr6jLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=am18S58M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF503606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 21:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF503606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=am18S58M
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f1c65634c3so1996813e0c.1
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 13:05:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798491948; cv=none;
        d=google.com; s=arc-20260327;
        b=myOsVDyODP5K/394q5hYsTjzPDfjPFoppO7CBIZdyLK/okhDitqnRX6+4A2kP27omG
         B1zw25VYEzB9AgAk8RE25EMC6nZNWfH5W+jlGh4alN8ycsElQjBzUeVQ1cZf2Oyc5Oz1
         aHXVcKqQWZQBNokUaMd/0g92oy5l9909wRmY4Y0rTK9+gq45gEx5D2tdepgdPB9EC7zK
         Yx6DKQcy4+pW35lE3GRet7Ap/vL4jrnMywnqgEFy6V8SXMxLeWnbn6m4bc+j8/9OiM0R
         odaBiPbWMx5JEvZs8JDOGKEvqM9eeBJxnvRofr96JjdagD8lJFTBG1eEHoFrk3PWZWTs
         xUOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=loJfYCsHJPrsOI/eDFFIE7Elh8u4hGcCJST/63Xz32Q=;
        fh=tCN+0L/LW7NuIY/Xtzp++lrPeZwhyr8T+idOOomUWQk=;
        b=OZLKEcfcAgS5H76EE0ZGajHKi7UbQxvvy0SEu9hD7V96ayomWLi1jmUh3SMDh6Qnxj
         slpaGLkC5CVFHpOujs36x9SKZ8S5cEmbwFkFfCHd4xbhO7SfKe5wF3J9IRilzYC4YGdE
         f1UX6KqHVvruS4rEO9x4hjJKY9f6KG28Kdf01HRzbB+x326HsSXn86Ovg3nNLmDG9Kan
         SEfNG0W0iWd2+ozYymY2PgXTV4p5xdZwvSxWMZFtJ3bWdSNpnjkDv50F2XBW9JYspIkL
         iBVdZeW5vQHsx3CQu/XqEQX7SrFw2a6x5R33V0ePIfsqLTYXkG2sbFJTLrqayTBgQrUS
         C95g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491948; x=1799096748; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=loJfYCsHJPrsOI/eDFFIE7Elh8u4hGcCJST/63Xz32Q=;
        b=am18S58M3hV9JiwQ/XpCuUgCWd3B+1cGLR7bppSuwrxPw6j0E5CTkU0AgE0rbDahx6
         0Dohx7nJCEaE85tywIb4Eo5z9QA4pFa0fLo5dRpIrORzawdxQKnEfd3Wx5X1H7FVsp4R
         nEXv/eG+oJaa2nJ99dJ7n0ChdTTZy9CBalhLlUwWRMFhcLNRscc7YfGVo0pl9jkmiVxv
         4rhSca8jkbaZH65GURPyPDLiDQTt99yQj4qFl5CrWsiwoFeilHOpYqm7D9aqVMjR6AEi
         hHqjpWP3FIt7mFJpqme/0TtzTHBq2MyR7DGaJ1IYA/BdvciO7clIoN7fFGKE2S0VWxEH
         NTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491948; x=1799096748;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=loJfYCsHJPrsOI/eDFFIE7Elh8u4hGcCJST/63Xz32Q=;
        b=LBV5L5SZsFp7dr1HcP3A2kUHpBEFfdk2YKdJcjbhnK5MSQLgEQGxWtQJiIy9CZBGgD
         E33W6XcaPSsFf81W7JCyRgA5WUjohlwEY2xiw6eqR9DJXvsVRnvN5c9Hnq3YMMx4gCU6
         NFREyGB20YZJ8n5ZYAWMgkvxEz0FlP3qR2eC41B2EYIFufblzx31X8ffqNcYyKTflPo+
         z43i+Z0/mDZGmouCjYEnDN06VOn98rZFpAw31EWd2/vuduhlFm1MM6L0f3Hs6LWVaabU
         UhZibmvlg+RBh/CMnZTKazMSQ/jSuasmXp2KOpOK8K17BAUNIWHsqtrgxpxwQiYdGeY1
         Ljbw==
X-Forwarded-Encrypted: i=1; AL+hErGD5LpqbVvOgx960ceYKCOw/+AbGmMXnPrJf3xQN+n3Unamjqa7CFWQTt+GxRbn47N9Dw872roZpA3xHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJg5b1jmWAbwSfUfKyPZdnv62rGrvdkoPs0Uurj5wvHbe5EE0j
	dkA61PnLijul03sIBPw+6+djkwytNROtE6Ugc4uk4eMIcfMiSB/mIkk0gkl9CIo3i94GoPiBTI0
	OQiRZpWHcU9Q3pNy2Rm33zuQ3A8tnmuAha8Mk
X-Gm-Gg: AZFdTZeZGPoSFeleytx5Wq98a48NP4a7XZ85BdvAZkYaFe5Dxz9BS1qUxLar1Njn9jD
	/UdbVbVBDH6Kr4n9qbWojx4qsMmllIrn9cb0JsVctwur+fwu2EFm+0syqrfCVkqyf0YavsFRSiF
	zDe5TuTw90RgC7/IFkWPhOuSNJ6ULO4IUhWv7OIDTy4k8iPQqiPMw9FlMF4IYJTvbf3SdsoEitM
	WbAmTgCNLXOQnGflY9GfDRdcFnVT+zbG5sTo28OCb0L4SM7GZazwE5gkcIqxIunsnt9kxfVM1/p
	DJZw1/k9NZogae2Cf9OvnjbPCzUixQBSi5E24jgR6XDpecfDuZIwd5+wO17jlJ7CX5/hZRGTczu
	a73tOSRDejbJBnETOEfP47V5qnDlmH1AcqDE6uYfJV+W+J/EzTuLYc4cyN01KNBSK/fVgwAadUI
	y0dFoNZfCkG1EWUks+cS4jN/qs49H4di9hXq96sX9sTLVgQBnYx3yowK/V1UdBQzO3bYtDhhQpN
	yNj4BvY8LDKC/rLHMmWSZdQo+nLje821QtkwvapbdZLejc=
X-Received: by 2002:a05:6123:2c7:b0:5ea:e196:272d with SMTP id
 71dfb90a1353d-5f1f4b88eebmr5539104e0c.6.1798491948465; Mon, 28 Dec 2026
 13:05:48 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 21:05:48 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 22:05:38 +0100
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 22:05:31 +0100
In-Reply-To: <b50a32fd-801c-44d8-8e8b-c7ffc506ab81@suse.com>
References: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
 <20261221-perf-btrfs-defrag-series-v2-3-af971d47c46c@gmail.com> <b50a32fd-801c-44d8-8e8b-c7ffc506ab81@suse.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Mon, 28 Dec 2026 21:05:48 +0000
X-Gm-Features: Aa3M54qioX1JgTWjggP8azjAz3g4tOUnujsQYXQZBpYkPDBI1svrzR57U7uAuPM
Message-ID: <CAKHwh-Etsuk_2EsvjZNR16Sitq3s67a1snHUzx4D9=OiYXAcqQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] btrfs: defrag: skip readahead until the first page
 cache gap
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for pointing me to Sashiko. I reproduced the problem with
successive 256 KiB ranges on a cold 32 MiB file. In v2, readahead
from one command made the next range look cached. Only 13 of 128
commands reached page_cache_sync_ra().

In v3 I only check the cache for user requests starting at offset
zero with readahead enabled. All 128 requests now reach
page_cache_sync_ra(), both with the file kept open and with a fresh
open for each range. Defragging the cached file in one go still
calls it just once.

Thanks,
Peder
