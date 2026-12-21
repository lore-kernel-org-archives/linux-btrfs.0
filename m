Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831622;
	b=tXbP2aNHCI4By6IBy4YMwbOe0xJNHCYRkKqIHTS6MyeIbsAhLAwCT1Ehrg9m/KHrDhyP
	 up1GcL+rnv24OpGf01YFlGQtxw6n7byWp3gCtJU4XaQAEUpTZpwhpYn9gY7Fh5rIBUiMc
	 DZ1G60LanVmkrmJb82QxcGmrTjdN6J0KF2diNQgs3HcpBsH81KB+FSvnxGWR9nRcUzcni
	 gjOenkYxftxaPOJSQJZUfexamsZUDRFdS8kJnNJP9lw+5FIBN/1rN3FW5cz3JEphp0C/R
	 se9wLdqJFa7PmZUACM0EmCIAOdtiwYNVmtC3UTCGamNU/b6eAahYHxgIRGezDjXMYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831622;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=U0ThBffMpwuo1sUqwQPfbA74PY3bZEIxd0iJ2kgbKi4=;
	b=MDfqsoKBmQTToYbnEHTAyNkZWZO8/N76glRE1ENNfKE4+PS5cfkjZWnHXioSBUi2OGLf
	 ARKrDErGCVzk3jAeTDHP9xMQdXTgK++DOFabd899lzkiqCpNmYpbaIkhTa1nteGhKRSUB
	 AvVMS0HYBB6RGrGLt4SDhm6saei03qsPNgx4PiP9UkorvsUGZ6X5H5SCxcgM2QyY0mEFT
	 9AI5zrLUFv6g5Qrs/FB5ZPxCfT9uzv2mpowPRy0GjvO1I388cAc/FpBEIlR0Vic9JWtV2
	 VDyC/km3jXc0EJNwJiBzc0H34dTDEqtyl+KvVDIO8JhmdFFRWEz9yCT7GNwGPav43Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vt80uMtV;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0018606A31A;
	Mon, 21 Dec 2026 05:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0018606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vt80uMtV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=U0ThBffMpwuo1sUqwQPfbA74PY3bZEIxd0iJ2kgbKi4=; b=vt80uMtVZrKSdFFdfWZvx3pOIi
	TNonFjGIx7s3NeIy0HtVqdNlgj//HtnJ82af9zL7QdntyrxFG++qB98XtUTaGmg7T7VOPfBx353xs
	HWnH1mUrFWV3U95AdyXfOQ/MM1n2vEpZhhbpwZm9Wr3DjP4yGi9Ac1fknvTmrWVKdJ8Seu5fFlawE
	RyMeXSYhyNDBcP4aQeFgNjPVVRCjdzWwWoV5QMOcvKjAC84cern0cDQ6yJYgSEjaVUVkVXUqz8wTL
	8aMEEjSUsB9QfwpWGTV6RNDTka298DyW61LqxD6sk0hHi1gSBaieZyHE3DO4hEP51vYJidNJlAcU+
	imWvMMBQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfW88-00000007DjR-2l7X;
	Mon, 21 Dec 2026 05:40:16 +0000
Date: Sun, 20 Dec 2026 21:40:16 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Waiman Long <longman@redhat.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	John Stultz <jstultz@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, linux-btrfs@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
Message-ID: <ayi7wEk7gUHQGZx7@infradead.org>
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217170850.3003141-2-penghuang@google.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

The disown/own API looks good, but it probably should be split into
a separate prep patch, with conversions to it right after.

And from grepping for rwsem_acquire_read there seems to be a few
other candidates.

