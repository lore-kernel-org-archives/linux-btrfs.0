Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129990;
	b=zpmRQ15iPo4xGJZ6q5b6029kBTS3JMY7D3u7eReMWZn3iSYLACDAOKS+v1UCBTWzc4Gr
	 l8yi5bRPi+cUjVtBktwh/rqLT1bvSDUNkeubuecAlslA30OOLD3Y8JiFj3k3ieGIjPc+u
	 23HEXi2bQ2f8FuxtSb3MS+Qogm1vHlCNqBa2bxuKy0WWYBJp9oES9ovwtwj61HgwXs59C
	 7Iy7WfAnyStbbJ8cpRTt0ku8HDLuY7/GnydIwW/uyNAlGCDvgsM3caWV3VIDQG8ZnmyAz
	 Hj4mLWLxCN+w6wRHNJXjAumFIqxJdfW3CQc4bTIDnyGUxjezZHqF3O75fifEbD9NrqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129990;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=juQrXh58yUOlK2uKyA2q9XmCPqX5T9dQ7QB8gKxsGew=;
	b=ZgC8eDW5VmNwms6eJ6Ifn+lx6LF/TlV0ZUXdoY/bjrJfS72wPWKg4yTECFeRoKrCrHsH
	 SrNW+JE85BVick0M6CLaTrKbit2DY5IoPpSB+JRTs7qwpaG8ggO/zEQz0AT7vZGd7b87D
	 KNrN3ffxE35P0tMOa6dIaSgj8sI9ZG6KQivuDWmKI1KtpsGUjf8EvYvjqezXxTAClRfb5
	 XjzlkVAdGxgOk1WGVwPtp7rQxZK+7f8YgXss54SECa+B5Fs6wxcoF1ZZ5EnGpk5QOVh99
	 69Nmjvn6FlCZ2jgeDBoSHSXntJM9J4L7U9iTtmgZxFveF7cIErGQ0TEZUh6HKH0MedA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/6AgBeu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E80F606A687;
	Sun, 13 Dec 2026 02:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/6AgBeu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 326AE1F01568;
	Sun, 13 Dec 2026 02:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129990;
	bh=juQrXh58yUOlK2uKyA2q9XmCPqX5T9dQ7QB8gKxsGew=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=d/6AgBeujgZeen1wvOEH2DkdrYg+f5pakaDU+9MimLqzrbWz561TSbOob0sOtnpLP
	 UJEl6o2JmHj2oev26lcmq19E/kO5byLUx61NoFCmeL9jFGQGOeNURN8Mn55F6bahzk
	 NB3XGNxGu4rQG+6qAGQOUQk2vTxxlBm8nBTyc5YEbYkR3Nku2oQDMpodaQbOi7JPV0
	 pRGnkPriJMYitpIfN9vtz0pJ/ZjWC9ZDHdbmvyPzHKXhVuoTeyD/RIO1L1mtyGqrJR
	 KPNY8YHUwOWT/p+YPFKRhzt2QFImOqcaqG8UErXP3ECQJyL1POYBzWdC80iqT3glGz
	 tRnRhbPseKAqg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1EFF13808236;
	Sun, 13 Dec 2026 02:46:30 +0000 (UTC)
Subject: Re: [GIT PULL] Btrfs fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <cover.1797126778.git.dsterba@suse.com>
References: <cover.1797126778.git.dsterba@suse.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <cover.1797126778.git.dsterba@suse.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/kdave/linux.git tags/for-7.4-rc6-tag
X-PR-Tracked-Commit-Id: e5e5a4c1981ec44ede25fa2eb79d0d4cf5893bbe
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
Message-Id: <179712998890.1597911.3164853838770183172.pr-tracker-bot@kernel.org>
Date: Sun, 13 Dec 2026 02:46:28 +0000
To: David Sterba <dsterba@suse.com>
Cc: torvalds@linux-foundation.org, David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 13 Dec 2026 03:13:23 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/kdave/linux.git tags/for-7.4-rc6-tag

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/09a36f3815fa2b8b490d085bd52abe1817fe9b25

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
