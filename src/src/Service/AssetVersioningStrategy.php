<?php

namespace App\Service;

use Symfony\Component\Asset\PackageInterface;
use Symfony\Component\DependencyInjection\Attribute\AutowireIterator;
use Symfony\Component\Asset\VersionStrategy\VersionStrategyInterface;

final class AssetVersioningStrategy implements VersionStrategyInterface
{
    /** @var PackageInterface[] $packages */
    private array $packages = [];

    public function __construct(
        #[AutowireIterator(tag:'asset.package', indexAttribute: 'package')]
        iterable $packages
    )
    {
        $this->packages = iterator_to_array($packages);
    }

    public function getVersion(string $path): string
    {
        foreach ($this->packages as $packageName => $package) {
            
        }

        throw new \InvalidArgumentException(\sprintf('No version found for asset: %s', $path));
    }

    public function applyVersion(string $path): string
    {
        return \sprintf('%s?%s', ltrim($path, '/'), $this->getVersion($path));
    }
}