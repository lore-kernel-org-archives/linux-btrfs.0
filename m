Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244650;
	b=PkNzc0WezmYWfqm5YiJXPgBCt+FRwOGtCDjQbYOCVWwsQQpQbLX9uZKBoCBqeu4z0REH
	 xruJIka4MSp3GLBekKIhh1aAk45qhGXxYMSQa83HHzjyIxJipi3dpyNQlr+O4yLoFuVxC
	 600fdFQLs4N9vyxn5h3/75grtdqv/hJdvTGvFJH7qa/2HndJQCEEF7VAJe3Ojmb5fkTry
	 bUMT/wfJvjHCJCpMprI5L3ZjAEtnhWNuR9/vodBzRDRx+jcjoqyv9rAnub6I+Dsfc15hN
	 4TcKQefAmxGNtfqqZupbVDwhGtyC7TP/wAxSRfLC3+HwKe563wdKM9HRLM3NM3KF7TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Llzojpi3ZTy0qVjyuL6OCagso/8oJm6Zkc8p3ktT538=;
	b=RIIWOG8bgpgll3PxrHpvd5YEXTTn2C+L/xL4zKa4v/Myrj+DxQ3eooahVP7py/OHvLS6
	 00YU9b3PJektRzoEbfXjFNp/d45qktjKqfBHvuP35ZH6ZAxPlmeAo2CijH5ocACwKCHr1
	 TfDIjkMsp7KWMerJu/TEVCMa3JFltQL1oaGw15QJBDPki4VGZ8BAT2m5e+AFJ95uKvDWK
	 NOyMPlYl7K2iUY0zWMtO0JRr211mbGOIyWSodAWNjkeOYsiKjWVyRI0Bogy5dVmnWzQE7
	 rNtGHvjNfBM5Y/G+tBqpDFOG8FeuPb22+sPNZYZ7wGkSosLfI8z9TykPYA3AfWVvOJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTA8lszV;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92176606A32C
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 00:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92176606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTA8lszV
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86672d0af34so1721036a34.3
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 16:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244649; x=1798849449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Llzojpi3ZTy0qVjyuL6OCagso/8oJm6Zkc8p3ktT538=;
        b=kTA8lszVbdVXXh/+tyRv5B15F/z/0HoO4uGjoplqESVhEswHy4/YBPDot0JpxyM8N4
         GPc9W3y1PY27jnkRgI7HJvdYYivderimOIMhSOXqlipMYAKvAMW631Wcyi+ZHWB6cR1A
         44x1DVzBxyHBLvW7lUXN3juL/ezsd9k6pMmnQi0VpsayTx9a6o7ezOB5lkS2ETcyPHFa
         PIKvmuuFEZ3GGBf+a4UHHEdYlA3N1AQbQg6CqcxS88578eITDo+DN530nngsSLj+1sP+
         zQ4NY78Ex8f4KEQgwvjyldRuafeSJtVEbwhwg8bAcnJ6m+BNQxIwzTi0nGvWLix0+41z
         OQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244649; x=1798849449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Llzojpi3ZTy0qVjyuL6OCagso/8oJm6Zkc8p3ktT538=;
        b=Afkkaj1TRKnhETjOaYe0DeqN/jgj3BjZoIJJ+kkyAw8+H/sn1Gcc4avE82xeT0ncHV
         OSPW092FZMQS96j1tDRefW+lUvD+CjluSg5hsHTQXvwxEZwv8G3ubzwNG2Iv5EZ7WG23
         2JWyXhcwBRmqHd434YtQ0zVOFDM+Fq7XnGu/P7bKNJp5oLwZ86TA6PUCBuEs/tR8lMRV
         +wXX7IDM0crpfPxba5ygXI95bylbW8RPJLMLEZGLtEM1ZJJmf/JEdF0lIQ6IXLMgHN6z
         0/3BkdOSZIpRqqMMdOrun1ZO5u2FUPMUqRIBAV3BIuVs7ctttNoJg6HxrKqF0C9FYtRA
         j1bw==
X-Gm-Message-State: AB4q+uHuge17KjSiRZmZR+rC8iVvgjM359yYuNCOzQ274bUGafoDUaBe
	K7kaiktpJyY1xM07tIq3L84uau7oYjF4K75rMPlXVy2vSFwC3k6BstMa
X-Gm-Gg: AZFdTZfakIwUKD0cINQhexGeJN9/KWQeKBkuvn75fNuIhzTGQXARKaStGFr30nXCfzD
	jlXqFvNdmIY8fzmm6rBf0cQ3e0yC23jbaBi7syItD8btrFkZIeSUs/zDjKRmDCk+3jQSSL7sEjK
	wMECYR/4El5UYX4CJm0a/s8SVV5Gw72aymfWOzKO/UMsg3ku3hjOJ9uDGuP3d8qi6JAxUbUhlaz
	QeSHE9TMcoUo7ByAao1FZx1MU3s4dNHrs43DhNreoCd2H6RCgPq+cpq/Tt8qCVb6YC3p9ycxrhX
	Bc4s/zIB1H4nj2BFcgpaxNkgBZr6fSTBPftl1mg/2lYfAllblw0SyLrvsVyqcw5Ptfkj1umcnHs
	0l2+gpizSap836nFF52lMGwCt8RqCfZpfCkxHseSeWbyYqErHrhnbc3fGtpBPj7VlGRMbzo9uRD
	pMwNYwBFSz/KDnhE3ET1I6ksBq66jjrbyqC0ZvZ0z6THsi7mg1E0UFJViQAWhU/aqgc16mpPne2
	cMQDaR9wZnR/u64vO38KO7jd4Mt7xRJuRWuJz7utL76iCD3wZnyUPFxkN/eBzb2LYEa0Xozq9cc
	0ObxSW6RUW2DkH+E6LY0qX9lLdcAxeyfd0zOIKwdPoy+XxrbXDOA8NnyTLqAlLntl7VFyKXJF04
	F3PR8MkxczA43DBrtUzDDPQ0uHOoVjqQGHzbcPrwJq7pTz13oB4eQnjSfxEDyf9rTu+ON8130Mc
	CRwxRprv7PSwwes3tSeDQ=
X-Received: by 2002:a05:6808:4f06:b0:57e:b7c8:b14 with SMTP id 5614622812f47-5899d9d0fe8mr12120423b6e.34.1798244649370;
        Fri, 25 Dec 2026 16:24:09 -0800 (PST)
Received: from starforge.tail297c8a.ts.net ([2601:801:180:e310::8e34])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-589c14881c7sm8967754b6e.7.2026.12.25.16.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:24:09 -0800 (PST)
From: "Randall P. Embry" <rpembry@gmail.com>
To: dsterba@suse.com
Cc: linux-btrfs@vger.kernel.org,
	mason@kernel.org,
	brauner@kernel.org
Subject: [RFC PATCH 2/2] btrfs: tests: check extent buffer reads at a folio boundary
Date: Fri, 25 Dec 2026 19:24:06 -0500
Message-ID: <20261226002406.24-3-rpembry@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226002406.24-1-rpembry@gmail.com>
References: <20261226002406.24-1-rpembry@gmail.com>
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

Exercise read_extent_buffer_view() in the existing extent buffer
memory tests. Check that a range ending exactly at the boundary
returns a direct pointer and the expected bytes.

When the dummy buffer has multiple folios, shift the start by one
byte. Check that the caller gets the expected bytes in its scratch
buffer when the extent buffer has no linear address.

OpenAI Codex wrote the test and exercised it on x86-64 and arm64.
Signed-off-by: Randall P. Embry <rpembry@gmail.com>
---
 fs/btrfs/tests/extent-io-tests.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/fs/btrfs/tests/extent-io-tests.c b/fs/btrfs/tests/extent-io-tests.c
index cd045778400d..77ea5351606d 100644
--- a/fs/btrfs/tests/extent-io-tests.c
+++ b/fs/btrfs/tests/extent-io-tests.c
@@ -712,6 +712,32 @@ static void init_eb_and_memory(struct extent_buffer *eb, void *memory)
 	write_extent_buffer(eb, memory, 0, eb->len);
 }
 
+static int test_eb_read_view(const struct extent_buffer *eb, const void *memory)
+{
+	u8 buf[32];
+	unsigned long start = min(eb->len, eb->folio_size) - sizeof(buf);
+	const void *view;
+
+	/* A range ending exactly at the boundary needs no copy. */
+	view = read_extent_buffer_view(eb, buf, start, sizeof(buf));
+	if (view == buf || memcmp(view, memory + start, sizeof(buf))) {
+		test_err("failed to read a range ending at the boundary");
+		return -EUCLEAN;
+	}
+
+	if (eb->len <= eb->folio_size)
+		return 0;
+
+	/* Shift by one byte to span two folios of the dummy buffer. */
+	start++;
+	view = read_extent_buffer_view(eb, buf, start, sizeof(buf));
+	if ((!eb->addr && view != buf) || memcmp(view, memory + start, sizeof(buf))) {
+		test_err("failed to read a range spanning two folios");
+		return -EUCLEAN;
+	}
+	return 0;
+}
+
 static int test_eb_mem_ops(u32 sectorsize, u32 nodesize)
 {
 	struct btrfs_fs_info *fs_info;
@@ -746,6 +772,10 @@ static int test_eb_mem_ops(u32 sectorsize, u32 nodesize)
 	if (ret < 0)
 		goto out;
 
+	ret = test_eb_read_view(eb, memory);
+	if (ret < 0)
+		goto out;
+
 	memcpy(memory, memory + 16, 16);
 	memcpy_extent_buffer(eb, 0, 16, 16);
 	ret = verify_eb_and_memory(eb, memory, "same page non-overlapping memcpy 1");
