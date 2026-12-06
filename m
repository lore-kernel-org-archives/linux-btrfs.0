Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592258;
	b=Tgym6n1QJj2XC3+mQm6NOtMAB6jzBkaoT+3hkbhhpDNA8iAAjMf8rbmoGyhw7ZCjDJGK
	 FXm3J5a7UHOKVYa61NLyBP8ruJSCk7nGDtpBDQnFv1Al2GRkOoUKm4iQA4gh0wNBetDgl
	 uP3dPEhYGn8O5nCvrTOb3xEDDnfC9JUHe3HW9ziI0TDcvZDArUZUHsG8pw4+vqEi4y4zx
	 N+PKA/Altd4WGuENFrLxwwYCmbYxoJVbUvQm7JGA0UvtTUp4YTFcVm4gOD3CwJ5Egfk/+
	 OuS6oGGPankczN+qQth7e6McUwOU74U4HR69FNyqJW4FbCH8q4gu4vVLuxoHNcb4LdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Yi+fBFH4SyLEubBUTC7oKhs1iBXT/xmQLRlGHVEsNUM=;
	b=xXB367dHHOgV7aT8m+5HGobOJEgCrUq6U5UkSzSRxy8kA5WJS09BYLLPLbKpito/EZfY
	 aWhdWAJyvsR6KP7Mszd2JqtCcvNkFPP4nNXA+HNNAuq6uKLVriEuBFXRKGOtJQZwbXRyb
	 bWQ1D4AqCCG0iCX9S5lLzZMriw4ZcgAGcFatvUwwWzg/WrEXxUOVyXMIv6AMFYyLZsMbL
	 mUmfwM68bEG/7EwjktCJ6sW44uNBc6flgocwXbOLZV0guI+8zYcIonIi3OhyOYj9Qy+lP
	 7gQnhSvIkjEoORLgEovk5O67mA6axmrJTKW1uAbRjZ/449GSl+Z/kxVMJ6xVjDbxbiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S467DXMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A528606A335;
	Sun,  6 Dec 2026 21:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S467DXMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35E221F0093B;
	Sun,  6 Dec 2026 21:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592258;
	bh=Yi+fBFH4SyLEubBUTC7oKhs1iBXT/xmQLRlGHVEsNUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S467DXMzb1Hh/aMBaaYnRzozAStJmSJITjEsGtZbPW2HQ+nAQOMkxYV1Rh7oI5yoj
	 sBLIZ5+5fMAoXbG+3kqKvLvMQa6N64y0Ibgd8DzWl/5houAXJ4xtdOnr6YlfmCfhtC
	 h95ajSj0nGCwya0GV6mb8+2wOgz/FA1AZDCpoE3hjT1tR2ZbXUUKHnQBaari/8Q8fF
	 OTjZLL1vGq8bn1M0OWn/FcX1N/2WE5mBksU7GYjK95gfKp6p+vwGnmV+m3ix2e1lsi
	 N05b+1BkkYobkxXaqNOOzdJqIoYu2Avv7ZSWyD1nRNes0kJGor8FuJeIfWMkER50aV
	 ml4UdBrEYt0yw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org,
	Zhenwen Liang <zhenwenliang@google.com>
Subject: Re: Request to backport 1b934cad5c0e ("btrfs: fix barrier usage in btrfs_record_root_in_trans()") to 6.18.y
Date: Sun,  6 Dec 2026 16:23:57 -0500
Message-ID: <2026-12-06-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205185201.683134-1-zhenwenliang@google.com>
References: <20261205185201.683134-1-zhenwenliang@google.com>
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

> Please consider backporting this upstream commit to 6.18.y:
>
>   1b934cad5c0e ("btrfs: fix barrier usage in btrfs_record_root_in_trans()")

Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
