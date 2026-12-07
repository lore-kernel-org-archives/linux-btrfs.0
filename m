Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660349;
	b=5CRUgRPyZAmdvcB5St3tWDYbE1sx9jYYiWuBHCnNWESjr+X5yjUnBtfgNN0o6ID2E8a1
	 8zOY0ThqW4Ycx5qkIHYO1xlDwN6i/uAAC8XgUaXD7dd/agQG4JGKG7dWCruGPKH+dbSye
	 GNTh/ORlvwJ1QUxdbdxcU/lGZo7hXT1jo+7w8WAVw57LX6wIzVbKk16hJ1L3RmtgARgXC
	 7d/OjOwiO/07oXZP8fHHlkdHb7KiRNREkLEu+PwLXMJM4S79+3iUQgHZAMtsbAQMRLmJR
	 uJdask5EbBMozhBlr6gqmwit9bsnY9DxbKvRmAS1qU7KgMEABEEq+G1lRDjA0lLOooA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660349;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kv0C/3olZlGvUFH5A9Fvf7gFiEDzr6/3x0Cx6S4JmFg=;
	b=1MO0PXtYYgjEvHdFLwXSD51BAweX7DtvqAmuwoCO/t2I9WjJtCkpPCUHeWT5C2LGqXSl
	 CkpG8MvLJpN9I11byfkqvOOTFSXoBlplZvmMYgUssXzlDxF41fORMmDJAJxYC5rix1E6p
	 AyPbsSeF4mKqzq4fmob2t2fhEIhZSmINEJ+tzinmMO1JpdGFpA5LVOZMbJS0r7CR7rmxa
	 DeeLBaAvJKqCmQJsvGPl+hC8zxPYRDn82UW5fx2xxLRSWMVmYb9h7d/zw7X0fWZlFwp40
	 9tRw35pqYGPUUzZchcjSeghLmo0gP7PhX6k6Bz/O4k7j1ZmoCT76jg4bJAGDN97UwPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2GR2tmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A83C606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2GR2tmK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F18D1F0093B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660349;
	bh=kv0C/3olZlGvUFH5A9Fvf7gFiEDzr6/3x0Cx6S4JmFg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=R2GR2tmKlh35q62AzZQW3I5D+nLQGRdkt3bBrgQWhRtjtlD3nCfPxtTCY3mmu23Hf
	 MXOaDEJk9QGiTQVtyUoBpcBffzOaf6B9O/fs0a7hvSWX9VKzkm57sMzbQtjaGjBnyc
	 h6QI+57fAZ8MTY7Xoi0BhscnQ5/AaumaJTkfYa/M7W19qq42XwGdBt2so64DfktqIs
	 JeyDFg+zFcRnxtr/koD5Zh0TP1R3B4rAZD8cs1G3fd3m/8floT191kJfH8bBNm1bkA
	 U9FWF4H8Z0aJHXiKCvRiTkpAel7FgxfYzJ3LAxMr//DhouOmqy/sT0bxkWNeI1hT5X
	 8CnPJra95MOpQ==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 0/6] btrfs: check we log all the csums for an extent
Date: Mon,  7 Dec 2026 16:18:58 +0000
Message-ID: <cover.1796660253.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796650570.git.fdmanana@suse.com>
References: <cover.1796650570.git.fdmanana@suse.com>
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

From: Filipe Manana <fdmanana@suse.com>

Some refactoring and cleanups plus add checks to verify if we logged all
the csums for an extent, triggering a warning if we did not and fallback
to a transaction commit in that case.

This is actually the same in the following patch:

https://lore.kernel.org/linux-btrfs/3a6d8884bdf54fd6928297bbb9292313ba86f0e5.1796335078.git.fdmanana@suse.com/

But split it into several small patches to make it easier to review and
also because there were actually separate changes bundled together.

V3: Use DEBUG_WARN() instead of WARN_ON() to please Sashiko.
V2: Removed now unused parameter log_root from log_extent_csums().

Filipe Manana (6):
  btrfs: factor out code to log csums from csum root into a helper
  btrfs: remove redundant log_root parameter from log_csums()
  btrfs: factor out code to log csums from ordered extent into a helper
  btrfs: simplify ordered extent iteration when logging csums
  btrfs: warn when we don't find all the csums we need to log in the csum root
  btrfs: warn when we don't find all the csums we need to log in an ordered extent

 fs/btrfs/tree-log.c | 212 +++++++++++++++++++++++---------------------
 1 file changed, 109 insertions(+), 103 deletions(-)

-- 
2.53.0

