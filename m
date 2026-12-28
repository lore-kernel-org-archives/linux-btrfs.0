Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454086;
	b=xTGqFwh0riLGsQOm7HHu1ttia2xse68QK6l3vt9XKYYx39MugPLDfwb3Wr/CF+PFbmzM
	 ziPNlUBX2b3zCxKYt0jIEj+C12px85KudwS68a8+viYVgU+9olUzmWFY7oo53gC125u/m
	 uxMMQCU5umU2QO9fcEYKqdxOl+aa0EXeJ6i60iWL6TiG0+0lTwWt6gAElbiuxs5ddfAEU
	 SeJ+kiYIgXHgl5e/FF6TPryHQPQXrw5fVrr/01dcI5cXzQN+P7nt78a2ZUrPKR61PvYuP
	 Frihi/ugEeJQVGvGN+kBmztuawz/KlwcyZ68W8CX98paH/n2z+my177PyyaJc4BaUbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6UY8ZWuFpoDqFGztgFHy8Jq6gBxWfkN7Nc857Jn1PAA=;
	b=V5rILi/MxjtEXAmRayDuVXG2Zc7GkzW3TJkn7dkL8Nx8DNO1Li59tE9MmCY1kXVuwTYD
	 bqAlZ6rkm6ciUI8OkxmjAS3wCAHz/Tq8AHVN4ECTzolV5eoIoSQdASnVAs1WW0oHUqUEm
	 FgyV7xNtApHdZKeE0R0zyw7e96UhjCkkIRC73siSeB/Sfq07YDHPIG5hrvUvhWhDlS7JI
	 Sbvxrt2IFdD6q8H1BtxuYHwoYvUdZ5LKB+h0i7FIQxKkVBAibt+G5J4iIVNqC2RvvWU8S
	 XdyFkE9msJ7aSsENF4ySlycMbLo8OZ66qUeazD+5OE7tqQkYImGsr+1RZe2u5I5xYUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0LVZIAa;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F50606A68A
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 10:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F50606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0LVZIAa
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9081423eec.0
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 02:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454085; x=1799058885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6UY8ZWuFpoDqFGztgFHy8Jq6gBxWfkN7Nc857Jn1PAA=;
        b=e0LVZIAaHIkJR4RLfcucK4WQamqf+00HWNIy8uzvq1lPaMnwAhi9D8BHypP8d6ecfx
         Nl1wY5PHw8GrlULLOsiUKTa1n9kIm1SpP77yKhr7deYFMaqsQh0v8eGEm3tgILGD0+N6
         VWDCvqMXVc0wyCQudtUUjWduEAGiEKe9vyLA6VjSgqEZNAhJtu/spkLz6wp33LzoFIIt
         quWDTO9TOWrVQVN2TCTCNcip9dmZiA8Rv9lFZa1JeuX9bhVFv1vPrAKzp2RqG2u8rjci
         irFNyrRmDU6p2u6bYSQsKhbh2YNy3z9vtFqPI0XK3DdaK1DUKEOEuO4Q7as/KsfmSUzB
         TEtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454085; x=1799058885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6UY8ZWuFpoDqFGztgFHy8Jq6gBxWfkN7Nc857Jn1PAA=;
        b=p5KLeYvtwiKKNKY5Hw4bLshQk0o+fKCGF1zbL6PQr8j3HP1/cHsRoL+Frl/NI19dyJ
         HsDZsZgxgqPmpClzbXe/1Kdb1NG27III0Z6qOhL04532JXzLlCL0k3JO1eg8HD12gWwz
         E6qHFHFDx7cpUv3+RdWG+o9evVf+ynyvZsPgrarE2ffCZRtYDabE5iMXKcOuu4EO4X1e
         Zv9s9P3FmQYqiUb5aPWZ82bBKOvMoVyA3dNoU1SiKzzrM0Aqm94mvrxBTNScGSGv1LmK
         6778LPWe/5pO6c3LcTtvf3EqOUeZwaxCsDHjcuaYrhMimTwuRKEpXIq3qP9Z6vHtqewp
         QUMA==
X-Forwarded-Encrypted: i=1; AL+hErGwmzZH4AaZt6+kWsS2NUt7qdujaLUrzkCpVji/TOM2v54W4c+5yBzUG0I8XC03+kP3Hb3q/IejcMDGZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZJUBoyVPIufXibb8JbyCkxxSjmZPcytGvJYiid+8s6qh6C5QB
	jptBSpOnDwClNZGBa3/RLBW1K2bLxpn59AP83dou7Gt3SA2Qc8KW5Dyf
X-Gm-Gg: AZFdTZc/1v6PMkg6W6P+x0aGi2TvOXosgpp4S5XCUEwKCKcv8JKGJxVUYvp97pOXVT9
	KSlNH2MCpqRzeg+MB2gsiZm6Ol38PqgmYApyQ/PWRjpo2eGH2jdZ29KcZhEXWhDAmuQd2jv7uh5
	Pvo0gigmICCemu8y7ci8Imuw7L86bWzDMWDYTRfd5wsSihjMV34knxC/k2eF/ubAApJVtk/wGP4
	7izR4uBtWAaqigX0u5uYar2fkhLi2vvrcgxe/FGVpcEMfIzb0iLRK+T/x4dwFxFWYq/rNYpqWMY
	fCqqknc2gs2m7jrKwuIdDkOJVNP1KlsW++GjeryP3WQV/UT/B5gnJCEQhQvsvws23HTIQsRRWm7
	OUENzcqf7KkS6OjAYMX577rUaoAY3Z2+TyCPMCBkoxoF0J+rYXk37su7kMbIeNNZjU1UrCq1GXB
	831dPS5H4GVwsEVUQia+1Qy9ZXXZ9vMqTm/aeAuHv+sGXn/I81W0Z2D0ONlAmIPL4cOOVE9bCt5
	mTftBgydStiQqaU24ZvMUYF0pYvit5F5UpKWETQzunwOrxnV4CxL7oFukOlrqTTLIdFZm3aHxM0
	H7bXQbVSj+aFjRBxJhY9adEVNtstm00pV1Vkdtg/1TyTROpdpMn4Mmdg4h/cpbA=
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr31441137eec.31.1798454085284;
        Mon, 28 Dec 2026 02:34:45 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm25866823eec.10.2026.12.28.02.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:34:44 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH 1/5] btrfs: fix BTRFS_IOC_GET_CSUMS returning a positive value on success
Date: Mon, 28 Dec 2026 10:34:21 +0000
Message-ID: <20261228103421.760321-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <582f8b35-a087-4554-8988-ae88bb832f25@gmx.com>
References: <20261225095347.238549-1-vineet789thakran@gmail.com> <582f8b35-a087-4554-8988-ae88bb832f25@gmx.com>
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

Nothing is missing on the btrfs side. This is a single, standalone patch.
The other four are unrelated fixes for other filesystems, and I numbered
them as one series by mistake. Sorry for the confusion.

Please go ahead and merge it. Thanks for the review and the Fixes tag.

Vineet
